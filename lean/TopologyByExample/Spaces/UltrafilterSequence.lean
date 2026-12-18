/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Spaces.CocountableLeafSpace
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.MadIdeal
public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Spaces.SparseTwin021
public import TopologyByExample.Spaces.SparseTwin022
public import TopologyByExample.Spaces.SparseTwin026
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Analysis.Real.Cardinality

/-!
# An anticompact separable Lindelöf sequence space

Replace the cofinite filter at each branch of a sequence space by a free
ultrafilter. At the extra point use the ideal of sets with countable real closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

/-- A unit interval with a sequence topology and one additional point. -/
def UltrafilterSequence := Option (Icc (0 : ℝ) 1)

namespace UltrafilterSequence

/-- Coordinates parametrising all points except the added point. -/
abbrev Seg := Icc (0 : ℝ) 1

private theorem cardinal_seg : #Seg = 𝔠 := mk_Icc_real zero_lt_one

private instance : Uncountable Seg := aleph0_lt_mk_iff.mp (cardinal_seg.symm ▸ aleph0_lt_continuum)
/-- The added point. -/
def p : UltrafilterSequence := (none : Option Seg)

/-- The point of the interval indexed by a given coordinate. -/
def pt (x : Seg) : UltrafilterSequence := (some x : Option Seg)

instance : Inhabited UltrafilterSequence := ⟨p⟩

private theorem cases_pt (x : UltrafilterSequence) : x = p ∨ ∃ y, x = pt y := by
  cases (show Option Seg from x) with
  | none => exact Or.inl rfl
  | some y => exact Or.inr ⟨y, rfl⟩

private theorem ne_p (x : Seg) : pt x ≠ p := Option.some_ne_none x

/-- A countable dense set in the interval. -/
def D : Set Seg := (exists_countable_dense Seg).choose

private theorem countD : D.Countable := (exists_countable_dense Seg).choose_spec.1

/-- Each point is approached by a sequence from the dense set. -/
theorem seq_exists (x : Seg) :
    ∃ u : ℕ → Seg, (∀ n, u n ∈ D) ∧ Tendsto u atTop (𝓝 x) :=
  mem_closure_iff_seq_limit.mp ((exists_countable_dense Seg).choose_spec.2 x)

/-- Fixed approximating sequences. -/
def u (x : Seg) := (seq_exists x).choose

private theorem memD (x : Seg) (n : ℕ) : u x n ∈ D := (seq_exists x).choose_spec.1 n

private theorem tends (x : Seg) : Tendsto (u x) atTop (𝓝 x) :=
  (seq_exists x).choose_spec.2

/-- The ultrafilter of trace points at a branch. -/
def F (x : Seg) : Ultrafilter Seg := Ultrafilter.map (u x) (hyperfilter ℕ)

private theorem trace (x : Seg) : D ∈ F x :=
  Ultrafilter.mem_map.mpr (Eventually.of_forall (memD x))

private theorem near (x : Seg) {A : Set Seg} (h : A ∈ 𝓝 x) : A ∈ F x :=
  Ultrafilter.mem_map.mpr (Nat.hyperfilter_le_atTop ((tends x) h))

instance : TopologicalSpace UltrafilterSequence where
  IsOpen U := (p ∈ U → ∃ C : Set Seg, IsClosed C ∧ C.Countable ∧ ∀ x ∉ C, pt x ∈ U) ∧
    ∀ x ∉ D, pt x ∈ U → pt ⁻¹' U ∈ F x
  isOpen_univ := ⟨fun _ ↦ ⟨∅, isClosed_empty, countable_empty, fun _ _ ↦ trivial⟩,
    fun _ _ _ ↦ univ_mem⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun hp ↦ ?_, fun x hx h ↦ inter_mem (hu.2 x hx h.1) (hv.2 x hx h.2)⟩
    obtain ⟨C, hc, hs, hm⟩ := hu.1 hp.1
    obtain ⟨E, hd, ht, hn⟩ := hv.1 hp.2
    exact ⟨C ∪ E, hc.union hd, hs.union ht, fun x h ↦
      ⟨hm x (fun c ↦ h (Or.inl c)), hn x (fun d ↦ h (Or.inr d))⟩⟩
  isOpen_sUnion S ho := by
    constructor
    · intro hp
      obtain ⟨U, hu, hpU⟩ := mem_sUnion.mp hp
      obtain ⟨C, hc, hs, hm⟩ := (ho U hu).1 hpU
      exact ⟨C, hc, hs, fun x h ↦ mem_sUnion.mpr ⟨U, hu, hm x h⟩⟩
    · intro x hx h
      obtain ⟨U, hu, hU⟩ := mem_sUnion.mp h
      exact mem_of_superset ((ho U hu).2 x hx hU) (preimage_mono (subset_sUnion_of_mem hu))

private theorem inj : Function.Injective pt := fun _ _ h ↦ Option.some.inj h

private theorem isolated {x : Seg} (hx : x ∈ D) : IsOpen ({pt x} : Set UltrafilterSequence) :=
  ⟨fun h ↦ ((ne_p x) (Eq.symm h)).elim, fun _ hy h ↦ (hy ((inj h).symm ▸ hx)).elim⟩

private theorem isClosed_pts {C : Set Seg} (hc : IsClosed C) (hs : C.Countable) :
    IsClosed (pt '' C) := by
  refine ⟨⟨fun _ ↦ ⟨C, hc, hs, fun x h hx ↦ ?_⟩, fun x _ hx ↦ ?_⟩⟩
  · obtain ⟨y, hy, he⟩ := hx
    exact h (inj he ▸ hy)
  · rw [preimage_compl, preimage_image_eq _ inj]
    exact near x (hc.isOpen_compl.mem_nhds (fun h ↦ hx ⟨x, h, rfl⟩))

instance : T1Space UltrafilterSequence where
  t1 x := by
    rcases cases_pt x with rfl | ⟨y, rfl⟩
    · exact ⟨⟨fun h ↦ (h rfl).elim,
        fun _ _ _ ↦ mem_of_superset univ_mem fun z _ ↦ ne_p z⟩⟩
    · simpa using isClosed_pts isClosed_singleton (countable_singleton y)

private def tail (x : Seg) (k : ℕ) : Set Seg :=
  insert x (range fun n ↦ u x (n + k))

private theorem open_tail (x : Seg) (k : ℕ) : IsOpen (pt '' tail x k) := by
  refine ⟨fun ⟨y, _, h⟩ ↦ (ne_p y h).elim, fun y hy h ↦ ?_⟩
  obtain ⟨z, hz, he⟩ := h
  obtain rfl := inj he
  rcases hz with rfl | ⟨n, rfl⟩
  · rw [preimage_image_eq _ inj]
    apply Ultrafilter.mem_map.mpr
    apply Nat.hyperfilter_le_atTop
    filter_upwards [eventually_ge_atTop k] with n hn
    exact Or.inr ⟨n-k, by simp [Nat.sub_add_cancel hn]⟩
  · exact (hy (memD _ _)).elim

private theorem closed_tail (x : Seg) (k : ℕ) : IsClosed (tail x k) :=
  ((tends x).comp (tendsto_add_atTop_nat k)).isCompact_insert_range.isClosed

private theorem count_tail (x : Seg) (k : ℕ) : (tail x k).Countable :=
  (countable_range _).insert _

instance : LindelofSpace UltrafilterSequence := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U ho hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ p))
  obtain ⟨C, hc, hs, hm⟩ := (ho i).1 hi
  have hv : (U i)ᶜ.Countable := by
    refine (hs.image pt).mono ?_
    intro z hz
    obtain ⟨x, rfl⟩ := (cases_pt z).resolve_left fun h ↦ hz (h.symm ▸ hi)
    exact ⟨x, by by_contra h; exact hz (hm x h), rfl⟩
  obtain ⟨J, hJ, hcov'⟩ := hv.isLindelof.elim_countable_subcover U ho fun z _ ↦ hcov (mem_univ z)
  refine ⟨insert i J, hJ.insert i, fun z _ ↦ ?_⟩
  by_cases hz : z ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, hz⟩
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (hcov' hz)
  exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, hzj⟩


private theorem thicken {C : Set Seg} (hc : IsClosed C) (hs : C.Countable) :
    ∃ S : Set Seg, IsOpen (pt '' S) ∧ IsClosed (pt '' S) ∧ C ⊆ S := by
  let : Countable C := hs.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hpos (n : ℕ) : 0 < r n := by unfold r; positivity
  have small (z : C) : ∃ k : ℕ, ∀ n ≥ k, dist (u z.val n) z.val < r (e z) :=
    eventually_atTop.1 ((tends z.val).eventually (Metric.ball_mem_nhds _ (hpos (e z))))
  choose k hk using small
  let S := ⋃ z : C, tail z.val (k z)
  have sub : C ⊆ S :=
    fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, Or.inl rfl⟩
  refine ⟨S, by unfold S; rw [image_iUnion]; exact isOpen_iUnion fun _ ↦ open_tail _ _,
    isClosed_pts ?_ (countable_iUnion fun _ ↦ count_tail _ _), sub⟩
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro y hy
  have hn : y ∈ Cᶜ := fun h ↦ hy (sub h)
  obtain ⟨ε, hp, hε⟩ := Metric.isOpen_iff.mp hc.isOpen_compl y hn
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const (half_pos hp))
  let F := e ⁻¹' Iio N
  have hf : F.Finite := (finite_Iio N).preimage he.injOn
  let K := ⋃ z ∈ F, tail z.val (k z)
  have hK : IsClosed K := hf.isClosed_biUnion fun _ _ ↦ closed_tail _ _
  have hnK : y ∈ Kᶜ := by
    intro h
    obtain ⟨z, _, hx⟩ := mem_iUnion₂.mp h
    exact hy (mem_iUnion.mpr ⟨z, hx⟩)
  filter_upwards [hK.isOpen_compl.mem_nhds hnK, Metric.ball_mem_nhds y (half_pos hp)] with w hw hd
  intro hx
  obtain ⟨z, hz⟩ := mem_iUnion.mp hx
  by_cases h : e z < N
  · exact hw (mem_iUnion₂.mpr ⟨z, h, hz⟩)
  have hd' : dist w z.val < ε / 2 := by
    refine lt_trans ?_ (hN _ (not_lt.mp h))
    rcases hz with rfl | ⟨n, rfl⟩
    · exact (dist_self z.val).symm ▸ hpos (e z)
    · exact hk z _ (Nat.le_add_left _ _)
  exact hε (Metric.mem_ball.mpr ((dist_triangle z.val w y).trans_lt
    (by rw [dist_comm z.val]
        exact (add_lt_add hd' (Metric.mem_ball.mp hd)).trans_eq (add_halves ε)))) z.property

instance : RegularSpace UltrafilterSequence := by
  apply ((regularSpace_tfae UltrafilterSequence).out 1 4).mpr
  intro x U h
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
  rcases cases_pt x with rfl | ⟨y, rfl⟩
  · obtain ⟨C, hc, hs, hm⟩ := ho.1 hx
    obtain ⟨S, hS, hcS, hsub⟩ := thicken hc hs
    refine ⟨_, hcS.isOpen_compl.mem_nhds (show p ∈ (pt '' S)ᶜ from
      fun ⟨z, _, he⟩ ↦ ne_p z he), hS.isClosed_compl, fun z hz ↦ hv ?_⟩
    rcases cases_pt z with rfl | ⟨b, rfl⟩
    · exact hx
    · exact hm b fun h ↦ hz ⟨b, hsub h, rfl⟩
  by_cases hy : y ∈ D
  · exact ⟨_, (isolated hy).mem_nhds rfl, isClosed_singleton, singleton_subset_iff.mpr (hv hx)⟩
  have ho' : IsOpen ((pt '' tail y 0) \ V) := by
    refine isOpen_iff_forall_mem_open.mpr fun z hz ↦
      ⟨_, singleton_subset_iff.mpr hz, ?_, rfl⟩
    obtain ⟨a, ha, rfl⟩ := hz.1
    rcases ha with rfl | ⟨n, rfl⟩
    · exact (hz.2 hx).elim
    · exact isolated (memD _ _)
  have hc := isClosed_pts (closed_tail y 0) (count_tail y 0)
  refine ⟨_, ((open_tail y 0).inter ho).mem_nhds ⟨⟨_, Or.inl rfl, rfl⟩, hx⟩, ?_,
    inter_subset_right.trans hv⟩
  convert hc.sdiff ho' using 1
  exact (sdiff_sdiff_right_self _ _).symm

private theorem closure_p (A : Set UltrafilterSequence) (hp : p ∉ A) :
    p ∈ closure A ↔ ¬(closure (pt ⁻¹' A)).Countable := by
  refine ⟨fun h hc ↦ ?_, fun hn ↦ ?_⟩
  · have hs : A ⊆ pt '' closure (pt ⁻¹' A) := by
      intro x hx
      obtain ⟨y, rfl⟩ := (cases_pt x).resolve_left fun e ↦ hp (e ▸ hx)
      exact ⟨_, subset_closure hx, rfl⟩
    obtain ⟨y, _, he⟩ := closure_minimal hs (isClosed_pts isClosed_closure hc) h
    exact ne_p y he
  · by_contra h
    obtain ⟨C, hc, hs, hm⟩ := (show IsOpen (closure A)ᶜ from
      isClosed_closure.isOpen_compl).1 h
    refine hn (hs.mono (closure_minimal (fun y hy ↦ ?_) hc))
    by_contra hy'
    exact hm y hy' (subset_closure hy)

instance : CountablyTightSpace UltrafilterSequence := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases h : x ∈ A
  · exact ⟨_, singleton_subset_iff.mpr h, countable_singleton _, subset_closure rfl⟩
  rcases cases_pt x with rfl | ⟨b, rfl⟩
  · obtain ⟨C, hc, hs, hm⟩ := exists_countable_dense_subset (pt ⁻¹' A)
    refine ⟨_, image_subset_iff.mpr hs, hc.image _,
      (closure_p (pt '' C) (fun ⟨x, _, he⟩ ↦ ne_p x he)).mpr ?_⟩
    rw [preimage_image_eq _ inj]
    exact fun hh ↦ (closure_p A h).mp hx (hh.mono (closure_minimal hm isClosed_closure))
  · have hs : (pt '' tail b 0).Countable := (count_tail _ _).image _
    refine ⟨A ∩ (pt '' tail b 0), inter_subset_left, hs.mono inter_subset_right,
      mem_closure_iff.mpr fun U ho hu ↦ ?_⟩
    obtain ⟨y, ⟨hy, ht⟩, ha⟩ := mem_closure_iff.mp hx _ (ho.inter (open_tail b 0))
      ⟨hu, _, Or.inl rfl, rfl⟩
    exact ⟨y, hy, ha, ht⟩

instance : SeparableSpace UltrafilterSequence := by
  have hc (x : Seg) : pt x ∈ closure (pt '' D) := by
    by_cases h : x ∈ D
    · exact subset_closure ⟨x, h, rfl⟩
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨z, hz, hd⟩ := Filter.nonempty_of_mem
      (show pt ⁻¹' U ∩ D ∈ (F x : Filter Seg) from inter_mem (ho.2 x h hu) (trace x))
    exact ⟨_, hz, z, hd, rfl⟩
  refine ⟨⟨pt '' D, countD.image _, fun x ↦ ?_⟩⟩
  rcases cases_pt x with rfl | ⟨b, rfl⟩
  · by_contra h
    obtain ⟨C, _, hs, hm⟩ := (show IsOpen (closure (pt '' D))ᶜ from
      isClosed_closure.isOpen_compl).1 h
    exact not_countable_univ (hs.mono fun y _ ↦ by
      by_contra hn
      exact hm y hn (hc _))
  exact hc b

instance : ScatteredSpace UltrafilterSequence := by
  refine scatteredSpace_iff_exists_isolated.mpr fun A ha ↦ ?_
  by_cases hD : ∃ y ∈ D, pt y ∈ A
  · obtain ⟨y, hy, hm⟩ := hD
    exact ⟨_, hm, _, (isolated hy).mem_nhds rfl, inter_subset_left⟩
  by_cases h : ∃ x, pt x ∈ A
  · obtain ⟨x, hx⟩ := h
    refine ⟨_, hx, _, (open_tail x 0).mem_nhds ⟨x, Or.inl rfl, rfl⟩, ?_⟩
    rintro _ ⟨⟨z, hz, rfl⟩, hm⟩
    rcases hz with rfl | ⟨n, rfl⟩
    · exact rfl
    · exact (hD ⟨_, memD _ _, hm⟩).elim
  obtain ⟨y, hy⟩ := ha
  obtain rfl := (cases_pt y).resolve_right fun ⟨z, he⟩ ↦ h ⟨z, he ▸ hy⟩
  refine ⟨_, hy, _, univ_mem, fun z hz ↦ ?_⟩
  exact (cases_pt z).resolve_right fun ⟨w, he⟩ ↦ h ⟨w, he ▸ hz.2⟩

/-- Adjoining one point to the interval preserves its cardinality. -/
theorem cardinal : #UltrafilterSequence = 𝔠 := by
  change #(Option Seg) = _
  rw [mk_option, cardinal_seg]
  simpa using continuum_add_nat 1

private theorem thin {s : Set Seg} (hs : s.Finite) {A : Set Seg} (ha : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ x ∈ s, B ∉ F x := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨A, Subset.rfl, ha, by simp⟩
  | @insert x s _ _ ih =>
    obtain ⟨B, hb, hi, hn⟩ := ih
    obtain ⟨C, hc, hj, hx⟩ := exists_infinite_subset_notMem hi (F x)
    refine ⟨C, hc.trans hb, hj, fun y hy ↦ ?_⟩
    rcases hy with rfl | hy
    · exact hx
    · exact fun h ↦ hn y hy (mem_of_superset h hc)

private theorem discrete_branches : IsDiscrete (pt '' Dᶜ) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  obtain ⟨y, hy, rfl⟩ := hx
  refine ⟨_, open_tail y 0, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨⟨_, Or.inl rfl, rfl⟩, y, hy, rfl⟩)⟩
  rintro _ ⟨⟨z, hz, rfl⟩, w, hw, he⟩
  obtain rfl := inj he
  rcases hz with rfl | ⟨n, rfl⟩
  · exact rfl
  · exact (hw (memD _ _)).elim

private theorem finite_away {K : Set UltrafilterSequence} (hk : IsCompact K) (hp : p ∉ K) :
    (pt ⁻¹' K).Finite := by
  let S := (pt ⁻¹' K) \ D
  have hs : S.Finite := by
    have ho : IsOpen (pt '' D) := isOpen_iff_forall_mem_open.mpr fun _ ⟨x, hx, h⟩ ↦
      ⟨{pt x}, singleton_subset_iff.mpr ⟨x, hx, rfl⟩, isolated hx, h.symm⟩
    have hd : IsDiscrete (K ∩ (pt '' D)ᶜ) := by
      apply discrete_branches.mono
      rintro z ⟨hz, hn⟩
      obtain ⟨y, rfl⟩ := (cases_pt z).resolve_left fun e ↦ hp (e ▸ hz)
      exact ⟨y, fun h ↦ hn ⟨_, h, rfl⟩, rfl⟩
    have hf := (hk.inter_right ho.isClosed_compl).finite hd
    simpa only [preimage_inter, preimage_compl, preimage_image_eq _ inj, S,
      sdiff_eq] using hf.preimage inj.injOn
  suffices hf : (pt ⁻¹' K ∩ D).Finite by
    exact (hs.union hf).subset fun x hx ↦ by
      by_cases h : x ∈ D
      · exact Or.inr ⟨hx, h⟩
      · exact Or.inl ⟨hx, h⟩
  by_contra hn
  obtain ⟨B, hb, hi, hf⟩ := thin hs hn
  let V := pt '' (D \ B ∪ S)
  have ho : IsOpen V := by
    refine ⟨fun ⟨y, _, he⟩ ↦ (ne_p _ he).elim, fun x hx h ↦ ?_⟩
    have hm : x ∈ D \ B ∪ S := by
      obtain ⟨y, hy, he⟩ := h
      exact inj he ▸ hy
    have hu := hf x (hm.resolve_left fun h ↦ hx h.1)
    unfold V
    rw [preimage_image_eq _ inj]
    exact mem_of_superset (inter_mem (trace x) (Ultrafilter.compl_mem_iff_notMem.mpr hu))
      subset_union_left
  have he : pt '' B = K ∩ Vᶜ := by
    ext z
    rcases cases_pt z with rfl | ⟨x, rfl⟩
    · exact ⟨fun ⟨_, _, h⟩ ↦ (ne_p _ h).elim, fun h ↦ (hp h.1).elim⟩
    change x ∈ pt ⁻¹' (pt '' B) ↔ x ∈ pt ⁻¹' K ∧ x ∉ pt ⁻¹' (pt '' (D \ B ∪ S))
    rw [preimage_image_eq _ inj, preimage_image_eq _ inj]
    exact ⟨fun h ↦ ⟨(hb h).1, fun g ↦ g.elim (fun e ↦ e.2 h) (fun e ↦ e.2 (hb h).2)⟩,
      fun h ↦ by
        by_contra hn
        by_cases hd : x ∈ D
        · exact h.2 (Or.inl ⟨hd, hn⟩)
        · exact h.2 (Or.inr ⟨h.1, hd⟩)⟩
  have hc : IsCompact (pt '' B) := he.symm ▸ hk.inter_right ho.isClosed_compl
  apply hi.image inj.injOn
  apply hc.finite
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  obtain ⟨y, hy, rfl⟩ := hx
  exact ⟨_, isolated (hb hy).2, inter_eq_left.mpr (singleton_subset_iff.mpr ⟨y, hy, rfl⟩)⟩

instance : AnticompactSpace UltrafilterSequence := by
  refine ⟨fun K hk ↦ ?_⟩
  suffices hf : (pt ⁻¹' K).Finite by
    refine ((hf.image pt).insert p).subset fun x hx ↦ ?_
    rcases cases_pt x with rfl | ⟨y, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr ⟨y, hx, rfl⟩
  by_contra hn
  let e := Set.Infinite.natEmbedding _ hn
  let v := Subtype.val ∘ e
  obtain ⟨x, φ, hm, ht⟩ := CompactSpace.tendsto_subseq v
  have hc := isClosed_pts ht.isCompact_insert_range.isClosed ((countable_range _).insert _)
  have hf := finite_away (hk.inter_right hc) (fun h ↦ by
    obtain ⟨z, _, hz⟩ := h.2
    exact ne_p z hz)
  have hi : Function.Injective (v ∘ φ) :=
    (Subtype.val_injective.comp e.injective).comp hm.injective
  exact infinite_range_of_injective hi (hf.subset (range_subset_iff.mpr fun n ↦
    ⟨(e (φ n)).property, _, Or.inr (mem_range_self n), rfl⟩))

/-- The branches form a continuum-sized discrete subset of a separable space. -/
theorem not_completelyNormal : ¬CompletelyNormalSpace UltrafilterSequence := by
  have := discrete_branches.to_subtype
  apply not_completelyNormalSpace_of_continuum_le_mk (s := pt '' Dᶜ)
  have h : #(univ : Set Seg) = 𝔠 := by rw [mk_univ, cardinal_seg]
  have hlt : #D < #(univ : Set Seg) := by
    rw [h]
    exact (le_aleph0_iff_set_countable.mpr countD).trans_lt aleph0_lt_continuum
  rw [mk_image_eq inj, compl_eq_univ_sdiff, mk_sdiff_eq_left infinite_univ hlt, h]

private theorem open_real {U : Set Seg} (h : IsOpen U) : IsOpen (pt '' U) := by
  refine ⟨fun ⟨_, _, he⟩ ↦ (ne_p _ he).elim, fun x _ hx ↦ ?_⟩
  rw [preimage_image_eq _ inj]
  obtain ⟨y, hy, he⟩ := hx
  exact near x (h.mem_nhds (inj he ▸ hy))

private theorem interval_p {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1) (hab : a < b) :
    p ∈ closure (pt '' (Subtype.val ⁻¹' Ioo a b : Set Seg)) := by
  apply (closure_p _ (by rintro ⟨_, _, he⟩; exact ne_p _ he)).mpr
  rw [preimage_image_eq _ inj]
  intro hc
  have hi : (Ioo a b).Countable := by
    refine (hc.image Subtype.val).mono fun x hx ↦ ?_
    exact ⟨⟨x, ha.trans hx.1.le, hx.2.le.trans hb⟩, subset_closure hx, rfl⟩
  apply aleph0_lt_continuum.not_ge
  rw [← mk_Ioo_real hab]
  exact le_aleph0_iff_set_countable.mpr hi

/-- Two disjoint open intervals have the added point in their closures. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected UltrafilterSequence := by
  intro h
  have ho (a b : ℝ) := open_real ((isOpen_Ioo (a := a) (b := b)).preimage
    (continuous_subtypeVal (p := fun x : ℝ ↦ x ∈ Seg)))
  refine disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
    ?_ (ho 0 (1/2)) (ho (1/2) 1)) (interval_p le_rfl (by norm_num) (by norm_num))
      (interval_p (by norm_num) le_rfl (by norm_num))
  apply disjoint_left.mpr
  rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
  obtain rfl := inj he
  exact hx.2.not_ge hy.1.le

end UltrafilterSequence

end TopologyByExample
