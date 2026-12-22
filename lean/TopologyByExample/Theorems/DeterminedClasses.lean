/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# Classes of spaces determined by two or three properties

Connected subspaces of the real line are intervals, compact Hausdorff almost discrete spaces are
one-point compactifications of discrete spaces, and homogeneous partition spaces are products of a
discrete and an indiscrete space. This file proves the implications between properties that these
descriptions give.

## Main statements

* `RealInterval.pointedContraction` and `RealInterval.nontrivialPointStabilizers`.
* `countable_of_compact_almostDiscrete_cozeroComplemented`: an uncountable one-point
  compactification of a discrete space is not cozero complemented.
* `HomogeneousPartition.locallyInjectivelyPathConnected_of_ccc`,
  `HomogeneousPartition.locallyInjectivelyPathConnected_of_density`,
  `HomogeneousPartition.locallyInjectivelyPathConnected_of_ch` and
  `HomogeneousPartition.locallyInjectivelyPathConnected_of_aleph_one`: homogeneous partition
  spaces whose classes must have at least continuum many points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal unitInterval

namespace TopologyByExample

universe u

namespace RealInterval

variable {X : Type*} [TopologicalSpace X] [EmbeddableInRealLine X] [PreconnectedSpace X]

/-- A connected subspace of the real line contracts to each of its points, keeping it fixed. -/
theorem pointedContraction (p : X) :
    (ContinuousMap.id X).HomotopicRel (ContinuousMap.const X p) {p} := by
  obtain ⟨f, hf⟩ := EmbeddableInRealLine.out (X := X)
  have hc : (range f).OrdConnected := (isPreconnected_range hf.continuous).ordConnected
  let e : X ≃ₜ range f := hf.toHomeomorph
  have hm (z : I × X) : (1 - (z.1 : ℝ)) * f z.2 + z.1 * f p ∈ range f :=
    hc.convex ⟨z.2, rfl⟩ ⟨p, rfl⟩ (by have := z.1.prop.2; linarith) z.1.prop.1 (by ring)
  have he (x : X) (h : f x ∈ range f) : e.symm ⟨f x, h⟩ = x := by
    rw [Homeomorph.symm_apply_eq]
    rfl
  have hq : Continuous fun z : I × X ↦ (⟨_, hm z⟩ : range f) := by
    have := hf.continuous
    exact Continuous.subtype_mk (by fun_prop) _
  refine ⟨⟨⟨⟨fun z ↦ e.symm ⟨_, hm z⟩, e.symm.continuous.comp hq⟩, fun x ↦ ?_, fun x ↦ ?_⟩, ?_⟩⟩
  · simpa using he x ⟨x, rfl⟩
  · simpa using he p ⟨p, rfl⟩
  · rintro t x rfl
    have : (1 - (t : ℝ)) * f x + t * f x = f x := by ring
    simpa [this] using he x ⟨x, rfl⟩

/-- For `u < v` some increasing homeomorphism of the real line moves the midpoint of `u` and `v` and
fixes every point outside the open interval between them. -/
private theorem exists_bump {u v : ℝ} (h : u < v) :
    ∃ g : ℝ ≃ₜ ℝ, StrictMono g ∧ (∀ t, t ∉ Ioo u v → g t = t) ∧ g ((u + v) / 2) ≠ (u + v) / 2 := by
  let g (t : ℝ) : ℝ := t + max 0 (min (t - u) (v - t)) / 2
  have hm : StrictMono g := by
    intro s t hst
    simp only [g, max_def, min_def]
    split_ifs <;> linarith
  have hc : Continuous g := by unfold g; fun_prop
  have ho (t : ℝ) (ht : t ∉ Ioo u v) : g t = t := by
    have : min (t - u) (v - t) ≤ 0 := by
      by_contra! hn
      exact ht ⟨by linarith [(lt_min_iff.mp hn).1], by linarith [(lt_min_iff.mp hn).2]⟩
    simp [g, max_eq_left this]
  have hs : Function.Surjective g := by
    intro y
    by_cases hy : y ∈ Ioo u v
    · obtain ⟨t, -, ht⟩ := intermediate_value_Icc h.le hc.continuousOn
        (show y ∈ Icc (g u) (g v) by
          rw [ho u (by simp), ho v (by simp)]
          exact Ioo_subset_Icc_self hy)
      exact ⟨t, ht⟩
    · exact ⟨y, ho y hy⟩
  refine ⟨(hm.orderIsoOfSurjective g hs).toHomeomorph, hm, ho, ?_⟩
  have : min ((u + v) / 2 - u) (v - (u + v) / 2) = (v - u) / 2 := by
    rw [show (u + v) / 2 - u = (v - u) / 2 by ring, show v - (u + v) / 2 = (v - u) / 2 by ring,
      min_self]
  change (u + v) / 2 + max 0 (min ((u + v) / 2 - u) (v - (u + v) / 2)) / 2 ≠ _
  rw [this, max_eq_right (by linarith)]
  intro h'
  linarith

/-- Each point of a nondegenerate connected subspace of the real line is fixed by a homeomorphism
different from the identity. -/
theorem nontrivialPointStabilizers [Nontrivial X] (x : X) :
    ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  obtain ⟨f, hf⟩ := EmbeddableInRealLine.out (X := X)
  have hc : (range f).OrdConnected := (isPreconnected_range hf.continuous).ordConnected
  obtain ⟨y, hy⟩ := exists_ne x
  let u := min (f x) (f y)
  let v := max (f x) (f y)
  have huv : u < v := min_lt_max.mpr (hf.injective.ne hy.symm)
  have hs : Icc u v ⊆ range f := by
    refine hc.out ?_ ?_
    · rcases min_choice (f x) (f y) with h | h <;> simp [u, h]
    · rcases max_choice (f x) (f y) with h | h <;> simp [v, h]
  obtain ⟨g, hg, ho, hn⟩ := exists_bump huv
  have hu : g u = u := ho u (by simp)
  have hv : g v = v := ho v (by simp)
  have hr (t : ℝ) : t ∈ range f ↔ g t ∈ range f := by
    by_cases ht : t ∈ Ioo u v
    · exact iff_of_true (hs (Ioo_subset_Icc_self ht))
        (hs ⟨(hu ▸ hg ht.1).le, (hv ▸ hg ht.2).le⟩)
    · rw [ho t ht]
  let e : X ≃ₜ range f := hf.toHomeomorph
  have he (z : X) : f ((e.trans ((g.subtype hr).trans e.symm)) z) = g (f z) :=
    congrArg Subtype.val (e.apply_symm_apply _)
  refine ⟨e.trans ((g.subtype hr).trans e.symm), hf.injective ?_, fun h ↦ ?_⟩
  · rw [he]
    refine ho _ fun h ↦ ?_
    rcases le_total (f x) (f y) with h' | h'
    · exact h.1.ne' (min_eq_left h').symm
    · exact h.2.ne (max_eq_left h').symm
  · obtain ⟨z, hz⟩ := hs (show (u + v) / 2 ∈ Icc u v by constructor <;> linarith)
    have := he z
    rw [h] at this
    exact hn (by rw [← hz]; exact this.symm)

end RealInterval

/-- A cozero complemented one-point compactification of a discrete space is countable. -/
theorem countable_of_compact_almostDiscrete_cozeroComplemented {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [AlmostDiscreteSpace X] [CozeroComplementedSpace X] :
    Countable X := by
  classical
  obtain ⟨p, hp, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  have hfin {U : Set X} (hU : IsOpen U) (h : p ∈ U) : Uᶜ.Finite := by
    refine hU.isClosed_compl.isCompact.finite ?_
    exact isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨{x}, hi x fun hxp ↦ hx (hxp ▸ h), by simpa using hx⟩
  have hcoz {V : Set X} (hV : IsCozero V) (h : p ∉ V) : V.Countable := by
    obtain ⟨g, hg, hgV⟩ := hV
    have hgp : g p = 0 := by
      have : p ∈ Vᶜ := h
      rwa [← hgV] at this
    have hs : V ⊆ ⋃ n : ℕ, {x | |g x| < 1 / ((n : ℝ) + 1)}ᶜ := fun x hx ↦ by
      have hx0 : g x ≠ 0 := fun h0 ↦ (hgV.subset (show x ∈ g ⁻¹' {0} from h0)) hx
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.mpr hx0)
      exact mem_iUnion.mpr ⟨n, not_lt.mpr hn.le⟩
    refine (countable_iUnion fun n ↦ (hfin ?_ ?_).countable).mono hs
    · exact isOpen_lt hg.abs continuous_const
    · simp only [mem_ofPred_eq, hgp, abs_zero]
      positivity
  have hinf : ({p}ᶜ : Set X).Infinite := fun h ↦ hp (by
    simpa using h.isClosed.isOpen_compl)
  let a := hinf.natEmbedding
  have ha (n : ℕ) : (a n : X) ≠ p := (a n).prop
  let U : Set X := range fun n ↦ (a n : X)
  have hUp : p ∉ U := by rintro ⟨n, hn⟩; exact ha n hn
  have hinj : Function.Injective fun n ↦ (a n : X) := Subtype.val_injective.comp a.injective
  have hU : IsCozero U := by
    let f : X → ℝ := Function.extend (fun n ↦ (a n : X)) (fun n ↦ 1 / ((n : ℝ) + 1)) 0
    have hfa (n : ℕ) : f (a n) = 1 / ((n : ℝ) + 1) := hinj.extend_apply _ _ n
    have hf0 (x : X) (hx : x ∉ U) : f x = 0 := Function.extend_apply' _ _ _ hx
    refine ⟨f, continuous_iff_continuousAt.mpr fun x ↦ ?_, ?_⟩
    · by_cases hx : x = p
      · subst hx
        rw [ContinuousAt, hf0 x hUp, Metric.tendsto_nhds]
        intro ε hε
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
        have hT : ((fun n ↦ (a n : X)) '' Iio n).Finite := (finite_Iio n).image _
        filter_upwards [hT.isClosed.isOpen_compl.mem_nhds (by rintro ⟨m, -, hm⟩; exact ha m hm)]
          with y hy
        by_cases hyU : y ∈ U
        · obtain ⟨m, rfl⟩ := hyU
          have hm : n ≤ m := not_lt.mp fun h ↦ hy ⟨m, h, rfl⟩
          simp only [hfa, dist_zero_right, Real.norm_eq_abs]
          rw [abs_of_pos (by positivity)]
          exact (one_div_le_one_div_of_le (by positivity) (by simpa using hm)).trans_lt hn
        · simpa [hf0 y hyU] using hε
      · have : 𝓝 x = pure x := isOpen_singleton_iff_nhds_eq_pure x |>.mp (hi x hx)
        rw [ContinuousAt, this]
        exact tendsto_pure_nhds f x
    · ext x
      refine ⟨?_, fun hx ↦ hf0 x hx⟩
      rintro hx ⟨n, rfl⟩
      have : f (a n) = 0 := hx
      rw [hfa] at this
      exact absurd this (by positivity)
  obtain ⟨V, hV, hd, hdense⟩ := CozeroComplementedSpace.out U hU
  have hVp : p ∉ V := by
    intro h
    obtain ⟨g, hg, hgV⟩ := hV
    have ho : IsOpen V := by
      rw [← isClosed_compl_iff, ← hgV]
      exact isClosed_singleton.preimage hg
    exact (infinite_range_of_injective hinj) ((hfin ho h).subset hd.subset_compl_right)
  have hall : (univ : Set X) ⊆ U ∪ V ∪ {p} := fun x _ ↦ by
    by_cases hx : x = p
    · exact Or.inr hx
    · obtain ⟨y, rfl, hy⟩ := hdense.inter_open_nonempty _ (hi x hx) ⟨x, rfl⟩
      exact Or.inl hy
  exact countable_univ_iff.mp ((((countable_range _).union (hcoz hV hVp)).union
    (countable_singleton p)).mono hall)

namespace HomogeneousPartition

variable {X : Type u} [TopologicalSpace X] [PartitionTopologySpace X]

private theorem isOpen_closure (x : X) : IsOpen (closure {x} : Set X) :=
  isClosed_compl_iff.mp (PartitionTopologySpace.closed _ isClosed_closure.isOpen_compl)

private theorem mem_open {x y : X} {U : Set X} (hU : IsOpen U) (hy : y ∈ closure ({x} : Set X))
    (hx : x ∈ U) : y ∈ U :=
  closure_minimal (singleton_subset_iff.mpr hx) (PartitionTopologySpace.closed U hU) hy

private theorem closure_eq {x y : X} (h : y ∈ closure ({x} : Set X)) :
    (closure {y} : Set X) = closure {x} := by
  refine Subset.antisymm (closure_minimal (singleton_subset_iff.mpr h) isClosed_closure) ?_
  refine closure_minimal (singleton_subset_iff.mpr ?_) isClosed_closure
  by_contra hx
  exact mem_open (isClosed_closure (s := ({y} : Set X))).isOpen_compl h hx
    (subset_closure rfl)

/-- If every class has at least continuum many points, then the space is locally injectively path
connected. -/
private theorem of_classes (h : ∀ x : X, 𝔠 ≤ #(closure {x} : Set X)) :
    LocallyInjectivelyPathConnectedSpace X := by
  classical
  refine ⟨fun x U hU hx ↦ ⟨closure {x}, isOpen_closure x, subset_closure rfl,
    fun y hy ↦ mem_open hU hy hx, ⟨fun y z hyz ↦ ?_⟩⟩⟩
  have hc : lift.{0} 𝔠 ≤ #(({y, z} : Set (closure ({x} : Set X)))ᶜ : Set _) := by
    have : ℵ₀ ≤ #(closure ({x} : Set X)) := aleph0_le_continuum.trans (h x)
    have := infinite_iff.mpr this
    rw [mk_compl_of_infinite _ ((toFinite _).lt_aleph0.trans_le (aleph0_le_mk _))]
    simpa using h x
  have hl : lift #ℝ ≤ lift.{0} #(({y, z} : Set (closure ({x} : Set X)))ᶜ : Set _) := by
    simpa [mk_real] using hc
  obtain ⟨j⟩ := lift_mk_le'.mp hl
  let g (t : I) : closure ({x} : Set X) := if t = 0 then y else if t = 1 then z else j t
  have hj (t : ℝ) : (j t : closure ({x} : Set X)) ≠ y ∧ (j t : closure ({x} : Set X)) ≠ z := by
    have h := (j t).prop
    rw [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at h
    exact h
  have hg : Continuous g := by
    refine continuous_def.mpr fun V hV ↦ ?_
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hV
    rcases eq_empty_or_nonempty (g ⁻¹' (Subtype.val ⁻¹' W)) with h0 | ⟨t, ht⟩
    · rw [h0]; exact isOpen_empty
    · convert isOpen_univ
      refine eq_univ_of_forall fun s ↦ ?_
      have hs : (g s : X) ∈ closure ({(g t : X)} : Set X) := by
        rw [closure_eq (g t).prop]
        exact (g s).prop
      have ht' : (g t : X) ∈ W := ht
      have : (g s : X) ∈ W := mem_open hW hs ht'
      exact this
  refine ⟨⟨⟨g, hg⟩, by simp [g], by simp [g]⟩, fun s t hst ↦ ?_⟩
  change g s = g t at hst
  have hjs := hj s
  have hjt := hj t
  simp only [g] at hst
  split_ifs at hst with h1 h2 h3 h4 h5 h6 h7 h8
  all_goals first
    | exact (by assumption : s = 0).trans (by assumption : t = 0).symm
    | exact (by assumption : s = 1).trans (by assumption : t = 1).symm
    | exact absurd hst hyz
    | exact absurd hst.symm hyz
    | exact absurd hst.symm hjt.1
    | exact absurd hst.symm hjt.2
    | exact absurd hst hjs.1
    | exact absurd hst hjs.2
    | exact Subtype.ext (j.injective (Subtype.ext hst))

variable [HomogeneousSpace X]

omit [PartitionTopologySpace X] in
private theorem mk_class (x y : X) : #(closure {x} : Set X) = #(closure {y} : Set X) := by
  obtain ⟨e, rfl⟩ := HomogeneousSpace.out x y
  rw [← image_singleton, ← e.image_closure]
  exact (mk_image_eq e.injective).symm

/-- The classes of a partition space. -/
private def classes (X : Type*) [TopologicalSpace X] : Set (Set X) := range fun x ↦ closure {x}

omit [HomogeneousSpace X] in
private theorem classes_disjoint : (classes X).PairwiseDisjoint id := by
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
  refine disjoint_left.mpr fun z hx hy ↦ hxy ?_
  exact (closure_eq hx).symm.trans (closure_eq hy)

omit [PartitionTopologySpace X] in
private theorem mk_le (x : X) : #X ≤ #(classes X) * #(closure {x} : Set X) := by
  have hu : ⋃₀ classes X = Set.univ :=
    eq_univ_of_forall fun y ↦ ⟨closure {y}, ⟨y, rfl⟩, subset_closure rfl⟩
  rw [← mk_univ, ← hu]
  refine (mk_sUnion_le _).trans (mul_le_mul_right (ciSup_le' ?_) _)
  rintro ⟨_, y, rfl⟩
  exact (mk_class y x).le

/-- A homogeneous partition space of at least continuum size satisfying the countable chain
condition is locally injectively path connected. -/
theorem locallyInjectivelyPathConnected_of_ccc
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (h : ¬ #X < 𝔠) : LocallyInjectivelyPathConnectedSpace X := by
  refine of_classes fun x ↦ ?_
  by_contra! hx
  have hs : #(classes X) ≤ ℵ₀ := by
    refine (hc _ ?_ classes_disjoint).le_aleph0
    rintro _ ⟨y, rfl⟩
    exact ⟨isOpen_closure y, y, subset_closure rfl⟩
  exact h ((mk_le x).trans_lt (mul_lt_of_lt aleph0_le_continuum
    (hs.trans_lt aleph0_lt_continuum) hx))

/-- A homogeneous partition space of more than continuum size and density at most the continuum is
locally injectively path connected. -/
theorem locallyInjectivelyPathConnected_of_density (hd : Cardinals.density X ≤ 𝔠)
    (h : ¬ #X ≤ 𝔠) : LocallyInjectivelyPathConnectedSpace X := by
  refine of_classes fun x ↦ ?_
  by_contra! hx
  obtain ⟨D, hD, hc⟩ := Cardinals.exists_dense_mk_le_density X
  have hs : #(classes X) ≤ 𝔠 := by
    refine le_trans ?_ (hc.trans hd)
    refine mk_le_of_surjective (f := fun d : D ↦ (⟨closure {d.val}, d.val, rfl⟩ : classes X)) ?_
    rintro ⟨_, y, rfl⟩
    obtain ⟨d, hdy, hdD⟩ := hD.inter_open_nonempty _ (isOpen_closure y) ⟨y, subset_closure rfl⟩
    exact ⟨⟨d, hdD⟩, Subtype.ext (closure_eq hdy)⟩
  exact h ((mk_le x).trans (mul_le_of_le aleph0_le_continuum hs hx.le))

/-- Under the continuum hypothesis, a homogeneous partition space that is not locally countable is
locally injectively path connected. -/
theorem locallyInjectivelyPathConnected_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁)
    (hl : ¬ LocallyCountableSpace X) : LocallyInjectivelyPathConnectedSpace X := by
  refine of_classes fun x ↦ ?_
  rw [← lift_continuum.{u, 0}, h, lift_aleph, Ordinal.lift_one]
  by_contra! hx
  refine hl ⟨fun y ↦ ⟨closure {y}, (isOpen_closure y).mem_nhds (subset_closure rfl), ?_⟩⟩
  rw [← le_aleph0_iff_set_countable, mk_class y x]
  exact Order.lt_succ_iff.mp (succ_aleph0 ▸ hx)

/-- A homogeneous partition space of size `ℵ₁ ≥ 𝔠` with uncountable classes is locally injectively
path connected. -/
theorem locallyInjectivelyPathConnected_of_aleph_one (h₁ : #X = ℵ₁) (h : ¬ #X < 𝔠)
    (hl : ¬ LocallyCountableSpace X) : LocallyInjectivelyPathConnectedSpace X := by
  refine locallyInjectivelyPathConnected_of_ch (lift_injective.{u} ?_) hl
  rw [lift_continuum, lift_aleph, Ordinal.lift_one]
  exact (h₁ ▸ not_lt.mp h).antisymm aleph_one_le_continuum

end HomogeneousPartition

end TopologyByExample
