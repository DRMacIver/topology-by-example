/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.MillerStageCurves
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Sequences

/-!
# Separable extension of the Bernstein–Fort construction

Use a sequence topology on a Bernstein set and let the new point avoid exactly the
subsets whose real closure stays in the Bernstein set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

open BernsteinUncountableClosed

/-- A Bernstein set with a sequence topology with one additional point. -/
def BernsteinSequence := Option bern

namespace BernsteinSequence

/-- The nonisolated point. -/
def p : BernsteinSequence := (none : Option bern)

/-- The isolated point indexed by a member of the Bernstein set. -/
def pt (x : bern) : BernsteinSequence := (some x : Option bern)

instance : Inhabited BernsteinSequence := ⟨p⟩

private theorem cases_pt (x : BernsteinSequence) : x = p ∨ ∃ y, x = pt y := by
  cases (show Option bern from x) with
  | none => exact Or.inl rfl
  | some y => exact Or.inr ⟨y, rfl⟩

private theorem ne_p (x : bern) : pt x ≠ p := Option.some_ne_none x

/-- A countable dense set in the Bernstein set. -/
def D : Set bern := (exists_countable_dense bern).choose

private theorem countD : D.Countable := (exists_countable_dense bern).choose_spec.1

/-- Each point is approached by a sequence from the dense set. -/
theorem seq_exists (x : bern) :
    ∃ u : ℕ → bern, (∀ n, u n ∈ D) ∧ Tendsto u atTop (𝓝 x) :=
  mem_closure_iff_seq_limit.mp ((exists_countable_dense bern).choose_spec.2 x)

/-- Fixed approximating sequences. -/
def u (x : bern) := (seq_exists x).choose

private theorem memD (x : bern) (n : ℕ) : u x n ∈ D := (seq_exists x).choose_spec.1 n

private theorem tends (x : bern) :
    Tendsto (fun n ↦ (u x n).val) atTop (𝓝 x.val) :=
  (continuous_subtypeVal.tendsto x).comp (seq_exists x).choose_spec.2

instance : TopologicalSpace BernsteinSequence where
  IsOpen U := (p ∈ U → ∃ C : Set ℝ, IsClosed C ∧ C ⊆ bern ∧ ∀ x : bern, x.val ∉ C → pt x ∈ U) ∧
    ∀ x ∉ D, pt x ∈ U → ∀ᶠ n in atTop, pt (u x n) ∈ U
  isOpen_univ := ⟨fun _ ↦ ⟨∅, isClosed_empty, empty_subset _, fun _ _ ↦ trivial⟩,
    fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun hp ↦ ?_, fun x hx h ↦ (hu.2 x hx h.1).and (hv.2 x hx h.2)⟩
    obtain ⟨C, hc, hs, hm⟩ := hu.1 hp.1
    obtain ⟨E, hd, ht, hn⟩ := hv.1 hp.2
    exact ⟨C ∪ E, hc.union hd, union_subset hs ht, fun x h ↦
      ⟨hm x (fun c ↦ h (Or.inl c)), hn x (fun d ↦ h (Or.inr d))⟩⟩
  isOpen_sUnion S ho := by
    constructor
    · intro hp
      obtain ⟨U, hu, hpU⟩ := mem_sUnion.mp hp
      obtain ⟨C, hc, hs, hm⟩ := (ho U hu).1 hpU
      exact ⟨C, hc, hs, fun x h ↦ mem_sUnion.mpr ⟨U, hu, hm x h⟩⟩
    · intro x hx h
      obtain ⟨U, hu, hU⟩ := mem_sUnion.mp h
      exact ((ho U hu).2 x hx hU).mono fun _ hn ↦ mem_sUnion.mpr ⟨U, hu, hn⟩

private theorem inj : Function.Injective pt := fun _ _ h ↦ Option.some.inj h

private theorem isolated {x : bern} (hx : x ∈ D) : IsOpen ({pt x} : Set BernsteinSequence) :=
  ⟨fun h ↦ ((ne_p x) (Eq.symm h)).elim, fun _ hy h ↦ (hy ((inj h).symm ▸ hx)).elim⟩

private theorem isClosed_pts {C : Set ℝ} (hc : IsClosed C) (hs : C ⊆ bern) :
    IsClosed (pt '' (Subtype.val ⁻¹' C : Set bern)) := by
  refine ⟨⟨fun _ ↦ ⟨C, hc, hs, fun x h hx ↦ ?_⟩, fun x _ hx ↦ ?_⟩⟩
  · obtain ⟨y, hy, he⟩ := hx
    exact h (inj he ▸ hy)
  · have hn : x.val ∈ Cᶜ := fun h ↦ hx ⟨x, h, rfl⟩
    filter_upwards [(tends x).eventually (hc.isOpen_compl.mem_nhds hn)] with n h
    rintro ⟨y, hy, he⟩
    exact h (inj he ▸ hy)

instance : T1Space BernsteinSequence where
  t1 x := by
    rcases cases_pt x with rfl | ⟨y, rfl⟩
    · exact ⟨⟨fun h ↦ (h rfl).elim,
        fun x _ _ ↦ Eventually.of_forall fun n ↦ ne_p (u x n)⟩⟩
    · have h := isClosed_pts isClosed_singleton (singleton_subset_iff.mpr y.property)
      rw [← image_singleton (f := (Subtype.val : bern → ℝ)),
        preimage_image_eq _ Subtype.val_injective, image_singleton] at h
      exact h

private def tail (x : bern) (k : ℕ) : Set bern :=
  insert x (range fun n ↦ u x (n + k))

private theorem open_tail (x : bern) (k : ℕ) : IsOpen (pt '' tail x k) := by
  refine ⟨fun ⟨y, _, h⟩ ↦ (ne_p y h).elim, fun y hy h ↦ ?_⟩
  obtain ⟨z, hz, he⟩ := h
  obtain rfl := inj he
  rcases hz with rfl | ⟨n, rfl⟩
  · filter_upwards [eventually_ge_atTop k] with n hn
    exact ⟨_, Or.inr ⟨n-k, by simp [Nat.sub_add_cancel hn]⟩, rfl⟩
  · exact (hy (memD _ _)).elim

private theorem closed_tail (x : bern) (k : ℕ) :
    IsClosed (Subtype.val '' tail x k : Set ℝ) := by
  rw [tail, image_insert_eq, ← range_comp]
  exact ((tends x).comp (tendsto_add_atTop_nat k)).isCompact_insert_range.isClosed
private theorem countable_closed {C : Set ℝ} (hc : IsClosed C) (hs : C ⊆ bern) : C.Countable := by
  by_contra h
  obtain ⟨_, hx, hn⟩ := meets_compl hc h
  exact hn (hs hx)

instance : LindelofSpace BernsteinSequence := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U ho hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ p))
  obtain ⟨C, hc, hs, hm⟩ := (ho i).1 hi
  have hv : (U i)ᶜ.Countable := by
    refine (((countable_closed hc hs).preimage
      (show Function.Injective (Subtype.val : bern → ℝ) from
        Subtype.val_injective)).image pt).mono ?_
    intro z hz
    obtain ⟨x, rfl⟩ := (cases_pt z).resolve_left fun h ↦ hz (h.symm ▸ hi)
    exact ⟨x, by by_contra h; exact hz (hm x h), rfl⟩
  obtain ⟨J, hJ, hcov'⟩ := hv.isLindelof.elim_countable_subcover U ho fun z _ ↦ hcov (mem_univ z)
  refine ⟨insert i J, hJ.insert i, fun z _ ↦ ?_⟩
  by_cases hz : z ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, hz⟩
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (hcov' hz)
  exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, hzj⟩


private theorem pts_closed {s : Set bern} (hs : IsClosed (Subtype.val '' s : Set ℝ)) :
    IsClosed (pt '' s) := by
  have h := isClosed_pts hs (image_subset_iff.mpr fun y _ ↦ y.property)
  rwa [preimage_image_eq _ Subtype.val_injective] at h

private theorem thicken {C : Set ℝ} (hc : IsClosed C) (hs : C ⊆ bern) :
    ∃ S : Set bern, IsOpen (pt '' S) ∧ IsClosed (pt '' S) ∧
      (Subtype.val ⁻¹' C : Set bern) ⊆ S := by
  let f (z : C) : bern := ⟨z, hs z.property⟩
  let : Countable C := (countable_closed hc hs).to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hpos (n : ℕ) : 0 < r n := by unfold r; positivity
  have small (z : C) : ∃ k : ℕ, ∀ n ≥ k, dist (u (f z) n).val z.val < r (e z) :=
    eventually_atTop.1 ((tends (f z)).eventually (Metric.ball_mem_nhds _ (hpos (e z))))
  choose k hk using small
  let S := ⋃ z : C, tail (f z) (k z)
  have sub : (Subtype.val ⁻¹' C : Set bern) ⊆ S :=
    fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, Or.inl rfl⟩
  refine ⟨S, by unfold S; rw [image_iUnion]; exact isOpen_iUnion fun _ ↦ open_tail _ _,
    pts_closed ?_, sub⟩
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro y hy
  have hn : y ∈ Cᶜ := fun h ↦ hy ⟨⟨y, hs h⟩, sub h, rfl⟩
  obtain ⟨ε, hp, hε⟩ := Metric.isOpen_iff.mp hc.isOpen_compl y hn
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const (half_pos hp))
  let F := e ⁻¹' Iio N
  have hf : F.Finite := (finite_Iio N).preimage he.injOn
  let K := ⋃ z ∈ F, Subtype.val '' tail (f z) (k z)
  have hK : IsClosed K := hf.isClosed_biUnion fun _ _ ↦ closed_tail _ _
  have hnK : y ∈ Kᶜ := by
    intro h
    obtain ⟨z, _, x, hx, heq⟩ := mem_iUnion₂.mp h
    exact hy ⟨x, mem_iUnion.mpr ⟨z, hx⟩, heq⟩
  filter_upwards [hK.isOpen_compl.mem_nhds hnK, Metric.ball_mem_nhds y (half_pos hp)] with w hw hd
  rintro ⟨x, hx, rfl⟩
  obtain ⟨z, hz⟩ := mem_iUnion.mp hx
  by_cases h : e z < N
  · exact hw (mem_iUnion₂.mpr ⟨z, h, x, hz, rfl⟩)
  have hd' : dist x.val z.val < ε / 2 := by
    refine lt_trans ?_ (hN _ (not_lt.mp h))
    rcases hz with rfl | ⟨n, rfl⟩
    · exact (dist_self z.val).symm ▸ hpos (e z)
    · exact hk z _ (Nat.le_add_left _ _)
  exact hε (Metric.mem_ball.mpr ((dist_triangle z.val x.val y).trans_lt
    (by rw [dist_comm z.val]
        exact (add_lt_add hd' (Metric.mem_ball.mp hd)).trans_eq (add_halves ε)))) z.property

instance : RegularSpace BernsteinSequence := by
  apply ((regularSpace_tfae BernsteinSequence).out 1 4).mpr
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
  obtain ⟨k, hk⟩ := eventually_atTop.1 (ho.2 y hy hx)
  refine ⟨_, (open_tail y k).mem_nhds ⟨y, Or.inl rfl, rfl⟩, pts_closed (closed_tail y k), ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  rcases hz with rfl | ⟨n, rfl⟩
  · exact hv hx
  · exact hv (hk _ (Nat.le_add_left _ _))

private def coords (A : Set BernsteinSequence) : Set ℝ := Subtype.val '' (pt ⁻¹' A)

private theorem approaches (x : bern) (hx : x ∉ D) :
    Tendsto (pt ∘ u x) atTop (𝓝 (pt x)) := by
  refine tendsto_def.mpr fun U hU ↦ ?_
  obtain ⟨V, hv, ho, h⟩ := mem_nhds_iff.mp hU
  exact (ho.2 x hx h).mono fun _ hn ↦ hv hn

instance : FrechetUrysohnSpace BernsteinSequence := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases h : x ∈ A
  · exact subset_seqClosure h
  rcases cases_pt x with rfl | ⟨b, rfl⟩
  · have hn : ¬closure (coords A) ⊆ bern := by
      intro hs
      have hc := isClosed_pts isClosed_closure hs
      have hm : A ⊆ pt '' (Subtype.val ⁻¹' closure (coords A) : Set bern) := by
        intro y hy
        obtain ⟨z, rfl⟩ := (cases_pt y).resolve_left fun e ↦ h (e ▸ hy)
        exact ⟨z, subset_closure ⟨z, hy, rfl⟩, rfl⟩
      obtain ⟨z, _, he⟩ := closure_minimal hm hc hx
      exact ne_p z he
    obtain ⟨y, hy, hny⟩ := not_subset.mp hn
    obtain ⟨w, hw, ht⟩ := mem_closure_iff_seq_limit.mp hy
    choose v hv he using hw
    refine ⟨pt ∘ v, hv, tendsto_def.mpr fun U hU ↦ ?_⟩
    obtain ⟨V, hVU, ho, hpV⟩ := mem_nhds_iff.mp hU
    obtain ⟨C, hc, hs, hm⟩ := ho.1 hpV
    have hyC : y ∈ Cᶜ := fun h ↦ hny (hs h)
    exact (ht.eventually (hc.isOpen_compl.mem_nhds hyC)).mono fun n h ↦
      hVU (hm (v n) (by rw [he]; exact h))
  by_cases hb : b ∈ D
  · obtain ⟨y, hy, hm⟩ := mem_closure_iff.mp hx _ (isolated hb) rfl
    exact subset_seqClosure ((mem_singleton_iff.mp hy) ▸ hm)
  have hf (k : ℕ) : ∃ n ≥ k, pt (u b n) ∈ A := by
    obtain ⟨y, ⟨z, hz, rfl⟩, hm⟩ := mem_closure_iff.mp hx _ (open_tail b k)
      ⟨b, Or.inl rfl, rfl⟩
    rcases hz with rfl | ⟨n, rfl⟩
    · exact (h hm).elim
    · exact ⟨_, Nat.le_add_left _ _, hm⟩
  choose v hv hm using hf
  exact ⟨_, hm, (approaches b hb).comp (tendsto_atTop_mono hv tendsto_id)⟩

instance : SeparableSpace BernsteinSequence := by
  have hc (x : bern) : pt x ∈ closure (pt '' D) := by
    by_cases h : x ∈ D
    · exact subset_closure ⟨x, h, rfl⟩
    exact mem_closure_of_tendsto (approaches x h)
      (Eventually.of_forall fun n ↦ ⟨_, memD x n, rfl⟩)
  refine ⟨⟨pt '' D, countD.image _, fun x ↦ ?_⟩⟩
  rcases cases_pt x with rfl | ⟨b, rfl⟩
  · by_contra h
    obtain ⟨C, hcC, hs, hm⟩ := (show IsOpen (closure (pt '' D))ᶜ from
      isClosed_closure.isOpen_compl).1 h
    exact not_countable_bern ((countable_closed hcC hs).mono fun y hy ↦ by
      by_contra hn
      exact hm ⟨y, hy⟩ hn (hc _))
  exact hc b

instance : ScatteredSpace BernsteinSequence := by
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
/-- The Bernstein set and its one-point extension both have cardinality continuum. -/
theorem cardinal : #BernsteinSequence = 𝔠 := by
  have h : #bern = 𝔠 := by
    exact (mk_range_eq _ (BernsteinRecursion.first_injective
      (fun a ↦ (enumeration a).val) (fun _ ↦ cardinal_member _))).trans
        BernsteinRecursion.cardinal_index
  change #(Option bern) = _
  rw [mk_option, h]
  simpa using continuum_add_nat 1

private theorem finite_inter {K : Set BernsteinSequence} (hK : IsCompact K)
    (hd : ∀ x ∈ D, pt x ∉ K)
    {C : Set ℝ} (hc : IsClosed C) (hs : C ⊆ bern) :
    (coords K ∩ C).Finite := by
  let S := pt '' (Subtype.val ⁻¹' C : Set bern)
  have hf : (K ∩ S).Finite := by
    apply (hK.inter_right (isClosed_pts hc hs)).finite
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    obtain ⟨y, _, rfl⟩ := hx.2
    refine ⟨_, open_tail y 0, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨⟨_, Or.inl rfl, rfl⟩, hx⟩)⟩
    rintro _ ⟨⟨z, hz, rfl⟩, hm⟩
    rcases hz with rfl | ⟨n, rfl⟩
    · exact rfl
    · exact (hd _ (memD _ _) hm.1).elim
  refine ((hf.preimage inj.injOn).image (Subtype.val : bern → ℝ)).subset ?_
  rintro _ ⟨⟨x, hx, rfl⟩, hc'⟩
  exact ⟨x, ⟨hx, x, hc', rfl⟩, rfl⟩

private theorem countable_coords {K : Set BernsteinSequence} (hK : IsCompact K)
    (hD : ∀ x ∈ D, pt x ∉ K) :
    (coords K).Countable := by
  have hd : IsDiscrete (coords K) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    have hs : coords K ⊆ bern := image_subset_iff.mpr fun y _ ↦ y.property
    have hn : x ∉ closure (coords K \ {x}) := by
      intro h
      obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h
      have he : insert x (range u) ⊆ coords K :=
        insert_subset hx (range_subset_iff.mpr fun n ↦ (hu n).1)
      have hf := finite_inter hK hD ht.isCompact_insert_range.isClosed (he.trans hs)
      rw [inter_eq_right.mpr he] at hf
      have hcl : IsClosed (range u) := (hf.subset (subset_insert _ _)).isClosed
      obtain ⟨n, hn⟩ := hcl.mem_of_tendsto ht (Eventually.of_forall mem_range_self)
      exact (hu n).2 hn
    refine ⟨(closure (coords K \ {x}))ᶜ, isClosed_closure.isOpen_compl, Set.ext fun y ↦ ?_⟩
    exact ⟨fun h ↦ by by_contra hy; exact h.1 (subset_closure ⟨h.2, hy⟩),
      fun h ↦ (mem_singleton_iff.mp h).symm ▸ ⟨hn, hx⟩⟩
  exact (HereditarilyLindelofSpace.isLindelof (coords K)).countable_of_isDiscrete hd

/-- Even the compact subspaces have only countably many points. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace BernsteinSequence := by
  rintro ⟨⟨K, hk, he⟩⟩
  have ho : IsOpen (pt '' D) := isOpen_iff_forall_mem_open.mpr fun _ ⟨x, hx, h⟩ ↦
    ⟨{pt x}, singleton_subset_iff.mpr ⟨x, hx, rfl⟩, isolated hx, h.symm⟩
  have hc (n : ℕ) := countable_coords ((hk n).inter_right ho.isClosed_compl)
    (fun x hx hm ↦ hm.2 ⟨x, hx, rfl⟩)
  refine not_countable_bern (((countD.image Subtype.val).union (countable_iUnion hc)).mono ?_)
  intro x hx
  by_cases h : ⟨x, hx⟩ ∈ D
  · exact Or.inl ⟨_, h, rfl⟩
  have hm : pt ⟨x, hx⟩ ∈ ⋃ n, K n := by rw [he]; trivial
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  exact Or.inr (mem_iUnion.mpr ⟨n, ⟨x, hx⟩,
    ⟨hn, fun ⟨y, hy, he⟩ ↦ h (inj he ▸ hy)⟩, rfl⟩)

/-- The complement of the countable dense set in the Bernstein set is
discrete of cardinality continuum, ruling out complete normality. -/
theorem not_completelyNormal : ¬CompletelyNormalSpace BernsteinSequence := by
  let S := (univ : Set bern) \ D
  have hd : IsDiscrete (pt '' S) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    obtain ⟨y, hy, rfl⟩ := hx
    refine ⟨_, open_tail y 0, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨⟨_, Or.inl rfl, rfl⟩, y, hy, rfl⟩)⟩
    rintro _ ⟨⟨z, hz, rfl⟩, w, hw, he⟩
    obtain rfl := inj he
    rcases hz with rfl | ⟨n, rfl⟩
    · exact rfl
    · exact (hw.2 (memD _ _)).elim
  have := hd.to_subtype
  apply not_completelyNormalSpace_of_continuum_le_mk (s := pt '' S)
  have h : #(univ : Set bern) = 𝔠 := by
    rw [mk_univ]
    exact (mk_range_eq _ (BernsteinRecursion.first_injective
      (fun a ↦ (enumeration a).val) (fun _ ↦ cardinal_member _))).trans
        BernsteinRecursion.cardinal_index
  have hlt : #D < #(univ : Set bern) := by
    rw [h]
    exact (le_aleph0_iff_set_countable.mpr countD).trans_lt aleph0_lt_continuum
  have hi : (univ : Set bern).Infinite :=
    aleph0_le_mk_set.mp (h.symm ▸ aleph0_lt_continuum.le)
  rw [mk_image_eq inj, show #S = _ from mk_sdiff_eq_left hi hlt, h]

end BernsteinSequence

end TopologyByExample
