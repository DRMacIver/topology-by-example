/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.GDelta.Basic
import TopologyByExample.Theorems.ForcingBaseTwin092
import all TopologyByExample.Spaces.CoveredLadder
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Group.Uniform

/-!
# A coarsening of the line with closed retracts and Gδ points

The filter condition forces failure of compact generation by maps from compact
Hausdorff domains. At each nonintegral point the integer translates converge
back to that point, whereas nonintegral translates of the integer lattice are
closed. These two properties constrain idempotent maps with unbounded range.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.FilteredTranslates

/-- A copy of the real line. -/
structure Space where
  /-- The real coordinate. -/
  val : ℝ

/-- Regard a real number as a point. -/
def pt : ℝ ≃ Space := ⟨Space.mk, Space.val, fun _ ↦ rfl, fun _ ↦ rfl⟩

instance : Nontrivial Space := pt.injective.nontrivial

/-- The distinguished sequence of natural numbers. -/
def d (n : ℕ) := pt n

/-- The usual integer lattice. -/
def grid : Set ℝ := range ((↑) : ℤ → ℝ)

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (pt ⁻¹' U) ∧
    (∀ x : ℝ, (x ∉ grid ∨ x = 0) → pt x ∈ U → ∀ᶠ n : ℕ in atTop, pt (x + n) ∈ U) ∧
    ∀ x ∈ U, ∀ᶠ n in (hyperfilter ℕ).toFilter, d n ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ Eventually.of_forall fun _ ↦ mem_univ _,
    fun _ _ ↦ Eventually.of_forall fun _ ↦ mem_univ _⟩
  isOpen_inter _ _ h g := ⟨h.1.inter g.1,
    fun x hx h' ↦ (h.2.1 x hx h'.1).and (g.2.1 x hx h'.2),
    fun x hx ↦ (h.2.2 x hx.1).and (g.2.2 x hx.2)⟩
  isOpen_sUnion s h := by
    refine ⟨?_,?_,?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1
    · rintro x hx ⟨U,hU,hu⟩
      exact ((h U hU).2.1 x hx hu).mono fun _ hn ↦ mem_sUnion_of_mem hn hU
    rintro x ⟨U,hU,hx⟩
    exact ((h U hU).2.2 _ hx).mono fun _ hn ↦ mem_sUnion_of_mem hn hU

private theorem continuous_pt : Continuous pt := continuous_def.mpr fun _ h ↦ h.1

private theorem shifts {x : ℝ} (h : x ∉ grid ∨ x = 0) :
    Tendsto (fun n : ℕ ↦ pt (x + n)) atTop (𝓝 (pt x)) :=
  tendsto_nhds.mpr fun _ ho hx ↦ ho.2.1 _ h hx

private theorem all_limits (x : Space) : Tendsto d (hyperfilter ℕ).toFilter (𝓝 x) :=
  tendsto_nhds.mpr fun _ ho hx ↦ ho.2.2 x hx

private theorem nat_limit : Tendsto d atTop (𝓝 (pt 0)) := by
  unfold d
  simpa only [zero_add] using shifts (Or.inr rfl)

private theorem diverge (x : ℝ) : Tendsto (fun n : ℕ ↦ x + n) atTop atTop :=
  tendsto_atTop_add_const_left _ _ tendsto_natCast_atTop_atTop

private theorem upper_closed {S : Set ℝ} (hc : IsClosed S) {b} (hs : S ⊆ Iic b) :
    IsClosed (pt '' S) := by
  apply isOpen_compl_iff.mp
  refine ⟨?_,?_,?_⟩
  · rw [preimage_compl, pt.injective.preimage_image]
    exact hc.isOpen_compl
  · intro x _ _
    exact ((diverge x).eventually (eventually_gt_atTop b)).mono fun _ hn h ↦
      hn.not_ge (hs (pt.injective.mem_set_image.mp h))
  intro _ _
  have h : ∀ᶠ n : ℕ in atTop, b < n :=
    tendsto_natCast_atTop_atTop.eventually (eventually_gt_atTop b)
  exact (h.filter_mono Nat.hyperfilter_le_atTop).mono fun _ hn he ↦
    hn.not_ge (hs (pt.injective.mem_set_image.mp he))

instance : T1Space Space := by
  constructor
  intro p
  obtain ⟨x,rfl⟩ := pt.surjective p
  simpa using upper_closed (isClosed_singleton (x := x)) (singleton_subset_iff.mpr self_mem_Iic)

/-- Each point is isolated by countably many open tests with complements bounded above. -/
theorem gdelta (p : Space) : IsGδ ({p} : Set Space) := by
  obtain ⟨x,rfl⟩ := pt.surjective p
  obtain ⟨V,hv,he⟩ := (isClosed_singleton (x := x)).isGδ.eq_iInter_nat
  have h : {pt x} = ⋂ n : ℕ, ⋂ m : ℕ, (pt '' ((V n)ᶜ ∩ Iic (m : ℝ)))ᶜ := by
    ext y
    obtain ⟨z,rfl⟩ := pt.surjective y
    simp only [mem_singleton_iff, pt.injective.eq_iff, mem_iInter, mem_compl_iff,
      pt.injective.mem_set_image, mem_inter_iff, mem_Iic]
    rw [← mem_singleton_iff, he, mem_iInter]
    refine ⟨fun hz n _ h' ↦ h'.1 (hz n), fun hz n ↦ ?_⟩
    obtain ⟨m,hm⟩ := exists_nat_gt z
    exact by_contra fun h' ↦ hz n m ⟨h',hm.le⟩
  rw [h]
  exact IsGδ.iInter fun n ↦ IsGδ.iInter_of_isOpen fun _ ↦
    (upper_closed ((hv n).isClosed_compl.inter isClosed_Iic) inter_subset_right).isOpen_compl

private theorem compact_test {U : Set Space}
    (h : ∀ K : Set Space, IsCompact K → IsOpen ((Subtype.val : K → Space) ⁻¹' U))
    {F : Filter ℕ} {x : Space} (hx : x ∈ U) {s : ℕ → Space} (hs : Tendsto s F (𝓝 x))
    (hc : IsCompact (insert x (range s))) : ∀ᶠ n in F, s n ∈ U := by
  obtain ⟨V,hv,he⟩ := isOpen_induced_iff.mp (h _ hc)
  have hx' : (⟨x,mem_insert x (range s)⟩ : ↥(insert x (range s))) ∈ Subtype.val ⁻¹' V := by
    rw [he]
    exact hx
  filter_upwards [hs.eventually (hv.mem_nhds (show x ∈ V from hx'))] with n hn
  have hy : (⟨s n,Or.inr (mem_range_self n)⟩ : ↥(insert x (range s))) ∈ Subtype.val ⁻¹' V := hn
  rw [he] at hy
  exact hy

private theorem compact_nat : IsCompact (range d) := by
  have h := nat_limit.isCompact_insert_range
  rw [insert_eq_of_mem (show pt 0 ∈ range d from ⟨0,by simp [d]⟩)] at h
  exact h

/-- Compact subspaces detect openness. -/
theorem one : CompactlyCoherentSpace Space := by
  apply CompactlyCoherentSpace.of_isOpen
  intro U h
  have he {x} (hx : x ∈ U) {s : ℕ → Space} (hs : Tendsto s atTop (𝓝 x)) :
      ∀ᶠ n in atTop, s n ∈ U := compact_test h hx hs hs.isCompact_insert_range
  refine ⟨?_, fun _ hx hu ↦ he hu (shifts hx),
    fun x hx ↦ compact_test h hx (all_limits x) (compact_nat.insert x)⟩
  apply isClosed_compl_iff.mp
  apply isSeqClosed_iff_isClosed.mp
  intro s x hs ht hx
  obtain ⟨n,hn⟩ := (he hx ((continuous_pt.tendsto x).comp ht)).exists
  exact hs n hn

private theorem nat_not_grid {t : ℝ} (h : t ∉ grid) (n : ℕ) : (n : ℝ) - t ∉ grid := by
  rintro ⟨k,hk⟩
  apply h
  refine ⟨n - k,?_⟩
  push_cast
  linarith

private theorem grid_closed {t : ℝ} (ht : t ∉ grid) :
    IsClosed {x : Space | x.val - t ∈ grid} := by
  apply isOpen_compl_iff.mp
  refine ⟨?_,?_,fun _ _ ↦ Eventually.of_forall (nat_not_grid ht)⟩
  · exact (Real.isClosed_range_intCast.preimage
      (continuous_id.sub (continuous_const (y := t)))).isOpen_compl
  intro x _ hx
  refine Eventually.of_forall fun n ↦ ?_
  change (x + n) - t ∉ grid
  rintro ⟨k,hk⟩
  apply hx
  refine ⟨k - n,?_⟩
  push_cast
  change _ = x - t
  linarith

private theorem grid_away (y : ℝ) : ∃ t : ℝ, t ∉ grid ∧ y - t ∉ grid := by
  obtain ⟨t,ht⟩ := (((countable_range ((↑) : ℤ → ℝ)).union
    (countable_range (fun k : ℤ ↦ y - k))).dense_compl ℝ).nonempty
  refine ⟨t,fun h ↦ ht (Or.inl h),?_⟩
  rintro ⟨k,hk⟩
  exact ht (Or.inr ⟨k,by linarith⟩)

private theorem ordinary {r : Space → Space} (hr : Continuous r) :
    Continuous (fun x : ℝ ↦ (r (pt x)).val) := by
  let f := fun x : ℝ ↦ (r (pt x)).val
  have hf := hr.comp continuous_pt
  have hc (S : Set ℝ) (hs : IsClosed S) (b : ℝ) (hb : S ⊆ Iic b) :
      IsClosed (f ⁻¹' S) := by
    have h := (upper_closed hs hb).preimage hf
    have he : (r ∘ pt) ⁻¹' (pt '' S) = f ⁻¹' S := by
      ext x
      exact pt.injective.mem_set_image (a := f x)
    rwa [he] at h
  have bound (p : ℝ) : ∃ b, ∀ᶠ x in 𝓝 p, f x ≤ b := by
    obtain ⟨t,ht,hy⟩ := grid_away (f p)
    obtain ⟨a,b,hp,hm,hi⟩ := exists_Icc_mem_subset_of_mem_nhds
      (((grid_closed ht).isOpen_compl.preimage hf).mem_nhds (x := p) hy)
    let F (k : ℤ) := Icc a b ∩ f ⁻¹' Icc (t + k) (t + k + 1)
    have hF (k : ℤ) : IsClosed (F k) :=
      isClosed_Icc.inter (hc _ isClosed_Icc _ Icc_subset_Iic_self)
    have idx {x : ℝ} {k : ℤ} (h : x ∈ F k) : ⌊f x - t⌋ = k := by
      have hne : f x - t ≠ (k : ℝ) + 1 := by
        intro he
        exact hi h.1 ⟨k + 1, by push_cast; exact he.symm⟩
      have h' : t + k ≤ f x ∧ f x ≤ t + k + 1 := h.2
      rw [Int.floor_eq_iff]
      constructor
      · linarith
      · exact lt_of_le_of_ne (by linarith) hne
    have hd : Pairwise (fun i j ↦ Disjoint (F i) (F j)) := fun _ _ hij ↦
      disjoint_left.mpr fun _ hu hv ↦ hij ((idx hu).symm.trans (idx hv))
    have hcover : Icc a b ⊆ ⋃ k, F k := by
      intro x hx
      refine mem_iUnion.mpr ⟨⌊f x - t⌋, hx, ?_⟩
      change t + _ ≤ f x ∧ f x ≤ t + _ + 1
      constructor
      · linarith [Int.floor_le (f x - t)]
      · linarith [Int.lt_floor_add_one (f x - t)]
    have hs := isPreconnected_Icc.subsingleton_setOf_inter_nonempty hF hd isCompact_Icc hcover
    obtain ⟨k,hk⟩ := mem_iUnion.mp (hcover hp)
    refine ⟨t + k + 1,?_⟩
    filter_upwards [hm] with x hx
    obtain ⟨l,hl⟩ := mem_iUnion.mp (hcover hx)
    obtain rfl : k = l := hs ⟨p,hp,hk⟩ ⟨x,hx,hl⟩
    exact hl.2.2
  change Continuous f
  rw [continuous_iff_isClosed]
  intro A ha
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro p hp
  obtain ⟨b,hb⟩ := bound p
  have h := hc _ (ha.inter isClosed_Iic) b inter_subset_right
  have hm := h.isOpen_compl.mem_nhds (x := p) (fun hx ↦ hp hx.1)
  exact mem_of_superset (inter_mem hm hb) fun _ hx hy ↦ hx.1 ⟨hy,hx.2⟩

/-- A continuous retraction with image unbounded above fixes a final ray. -/
private theorem unbounded {r : Space → Space} (hr : Continuous r)
    (hi : ∀ x, r (r x) = r x)
    (hu : ¬ BddAbove (range (fun x : ℝ ↦ (r (pt x)).val))) : r = id := by
  let f := fun x : ℝ ↦ (r (pt x)).val
  have hf : Continuous f := ordinary hr
  have hfix (y) (hy : f 0 ≤ y) : r (pt y) = pt y := by
    obtain ⟨b,hb,hby⟩ := not_bddAbove_iff.mp hu y
    have hm := (isPreconnected_range hf).ordConnected.out (mem_range_self 0) hb
      (show y ∈ Icc (f 0) b from ⟨hy,hby.le⟩)
    obtain ⟨x,rfl⟩ := hm
    exact hi _
  let g := fun x ↦ f x - x
  have hg : Continuous g := hf.sub continuous_id
  have hs : gridᶜ ⊆ g ⁻¹' grid := by
    intro x hx
    have ht := (hr.tendsto _).comp (shifts (Or.inl hx))
    apply (grid_closed hx).mem_of_tendsto ht
    filter_upwards [(diverge x).eventually (eventually_ge_atTop (f 0))] with n hn
    change (r (pt (x + n))).val - x ∈ grid
    rw [hfix _ hn]
    refine ⟨n, ?_⟩
    change ((n : ℤ) : ℝ) = x + n - x
    push_cast
    ring
  have hd : Dense gridᶜ := (countable_range ((↑) : ℤ → ℝ)).dense_compl ℝ
  have he : MapsTo g univ grid := fun x _ ↦
    closure_minimal hs (Real.isClosed_range_intCast.preimage hg) (hd x)
  funext p
  obtain ⟨x,rfl⟩ := pt.surjective p
  have hx := isPreconnected_univ.constant_of_mapsTo
    Real.isClosedEmbedding_intCast.isInducing.isDiscrete_range hg.continuousOn he
    (mem_univ x) (mem_univ (f 0))
  have hz : g (f 0) = 0 := sub_eq_zero.mpr (congrArg Space.val (hfix _ le_rfl))
  exact pt.symm.injective (sub_eq_zero.mp (hx.trans hz))

/-- Both alternatives for the ordinary closed interval range give closed retracts. -/
theorem closed_retracts : ClosedRetracts Space := by
  constructor
  intro A r hr ha he
  let f := fun x : ℝ ↦ (r (pt x)).val
  by_cases h : BddAbove (range f)
  · obtain ⟨b,hb⟩ := h
    have h' : IsClosed {x | f x = x} := isClosed_eq (ordinary hr) continuous_id
    have hh : pt '' {x | f x = x} = A := by
      ext p
      obtain ⟨x,rfl⟩ := pt.surjective p
      rw [pt.injective.mem_set_image]
      exact ⟨fun hx ↦ (show r (pt x) = pt x from pt.symm.injective hx) ▸ ha _,
        fun hx ↦ congrArg Space.val (he hx)⟩
    rw [← hh]
    apply upper_closed h' (b := b)
    exact fun x hx ↦ hb (show x ∈ range f from ⟨x,hx⟩)
  obtain rfl := unbounded hr (fun x ↦ he (ha x)) h
  rw [Set.eq_univ_of_forall ha]
  exact isClosed_univ

private theorem inj : Function.Injective d := fun _ _ h ↦ Nat.cast_injective (pt.injective h)

private theorem small_closed {T : Set ℕ} (ht : Tᶜ ∈ hyperfilter ℕ) {A : Set Space}
    (h : A ⊆ d '' T) : IsClosed (insert (pt 0) A) := by
  have hs : pt ⁻¹' insert (pt 0) A ⊆ grid := by
    intro x hx
    rcases hx with hx | hx
    · exact ⟨0,by rw [pt.injective hx]; simp⟩
    obtain ⟨n,_,hn⟩ := h hx
    exact ⟨n,by push_cast; exact pt.injective hn⟩
  apply isOpen_compl_iff.mp
  refine ⟨?_,?_,?_⟩
  · rw [preimage_compl]
    apply isOpen_compl_iff.mpr
    rw [← image_preimage_eq_of_subset hs]
    exact Real.isClosedEmbedding_intCast.isClosedMap _ (isClosed_discrete _)
  · intro x hx hu
    have h' : x ∉ grid := hx.resolve_right fun he ↦ hu (Or.inl (congrArg pt he))
    refine Eventually.of_forall fun n hn ↦ h' ?_
    obtain ⟨k,hk⟩ := hs (show (x + n) ∈ pt ⁻¹' insert (pt 0) A from hn)
    refine ⟨k - n,?_⟩
    push_cast
    linarith
  intro _ _
  have hh : ∀ᶠ n in (hyperfilter ℕ).toFilter, n ∉ T := ht
  filter_upwards [hh, (eventually_gt_atTop 0).filter_mono Nat.hyperfilter_le_atTop] with n hn hp
  rintro (he | he)
  · exact hp.ne' (inj (show d n = d 0 from he.trans (by simp [d])))
  exact hn (inj.mem_set_image.mp (h he))

private theorem compact_trace {K : Set Space} (hk : IsCompact K) (ho : pt 0 ∉ K) :
    (K ∩ range d).Finite := by
  have hs : (d ⁻¹' K).Finite := by
    by_contra hi
    obtain ⟨T,hT,ht,hc⟩ := CoveredLadder.split hi
    let E := d '' T
    have hkE : E ⊆ K := image_subset_iff.mpr hT
    have hdE : IsDiscrete E := by
      apply isDiscrete_iff_forall_mem_exists_isClosed.mpr
      intro A hA
      refine ⟨_,small_closed hc hA,?_⟩
      ext x
      exact ⟨fun hx ↦ hx.1.resolve_left (fun he ↦ ho (he ▸ hkE hx.2)), fun hx ↦ ⟨Or.inr hx,hA hx⟩⟩
    have hkc := hk.inter_right (small_closed hc (show E ⊆ d '' T from Subset.rfl))
    have he : K ∩ insert (pt 0) E = E := by
      ext x
      exact ⟨fun hx ↦ hx.2.resolve_left (fun he ↦ ho (he ▸ hx.1)), fun hx ↦ ⟨hkE hx,Or.inr hx⟩⟩
    rw [he] at hkc
    exact (ht.image inj.injOn) (hkc.finite hdE)
  apply (hs.image d).subset
  rintro _ ⟨hx,n,rfl⟩
  exact ⟨n,hx,rfl⟩

private theorem not_closed_nat : ¬ IsClosed (range d) := by
  intro hc
  obtain ⟨n,hn⟩ := hc.mem_of_tendsto (all_limits (pt (-1)))
    (Eventually.of_forall mem_range_self)
  have he : (n : ℝ) = -1 := pt.injective hn
  linarith [Nat.cast_nonneg (α := ℝ) n]

/-- The natural numbers are compact and not closed. -/
theorem not_kc : ¬ KCSpace Space :=
  fun h ↦ not_closed_nat (h.isClosed_of_isCompact _ compact_nat)

/-- The natural numbers pass all compact Hausdorff domain tests without being closed. -/
theorem not_two : ¬ CompactlyGeneratedSpace Space := by
  intro h
  have hc : IsClosed (range d) := by
    apply CompactlyGeneratedSpace.isClosed'
    intro Z _ _ _ f hf
    apply isOpen_compl_iff.mp
    apply isOpen_iff_mem_nhds.mpr
    intro z hz
    have hz' : z ∈ f ⁻¹' ({pt 0} : Set Space)ᶜ := by
      intro he
      exact hz ⟨0,by simp [d, show f z = pt 0 from he]⟩
    obtain ⟨C,hm,hc,hs⟩ := exists_mem_nhds_isClosed_subset
      ((isOpen_compl_singleton.preimage hf).mem_nhds hz')
    have ht := compact_trace (hc.isCompact.image hf)
      (fun he ↦ image_subset_iff.mpr hs he (mem_singleton _))
    have hu := (ht.isClosed.preimage hf).isOpen_compl.mem_nhds
      (x := z) (fun hy ↦ hz hy.2)
    exact mem_of_superset (inter_mem hm hu) fun _ hy h ↦ hy.2 ⟨mem_image_of_mem _ hy.1,h⟩
  exact not_closed_nat hc

private theorem compact_subseq {s : ℕ → Space} {A : Set Space} {x : Space}
    (hs : Tendsto s atTop (𝓝 x)) (hx : x ∈ A) (ha : A ⊆ range s) : IsCompact A := by
  classical
  let f (n : ℕ) := if s n ∈ A then s n else x
  have ht : Tendsto f atTop (𝓝 x) := by
    apply tendsto_nhds.mpr
    intro U hu h
    filter_upwards [hs.eventually (hu.mem_nhds h)] with n hn
    exact iteInduction (fun _ ↦ hn) (fun _ ↦ h)
  have he : insert x (range f) = A := by
    ext y
    constructor
    · rintro (rfl|⟨n,rfl⟩)
      · exact hx
      exact iteInduction (fun h ↦ h) (fun _ ↦ hx)
    intro h
    obtain ⟨n,rfl⟩ := ha h
    exact Or.inr ⟨n, ite_eq_left h⟩
  exact he ▸ ht.isCompact_insert_range

private theorem compact_coset {A : Set Space} {c : ℝ} (hc : Int.fract c ≠ 0)
    (ha : A ⊆ range (fun n : ℕ ↦ pt (c + n))) : IsCompact A := by
  rcases A.eq_empty_or_nonempty with he | ⟨x,hx⟩
  · rw [he]; exact isCompact_empty
  obtain ⟨k,rfl⟩ := ha hx
  have hh : c + k ∉ grid := by
    unfold grid
    rw [← Int.fract_ne_zero_iff, Int.fract_add_natCast]
    exact hc
  apply compact_subseq _ hx ha
  apply ((shifts (Or.inl hh)).comp (tendsto_sub_atTop_nat k)).congr'
  filter_upwards [eventually_ge_atTop k] with n hn
  simp only [Function.comp_apply, Nat.cast_sub hn]
  ring_nf

private theorem truncation {K : Set Space} (hk : IsCompact K) (b : ℝ) :
    IsCompact ((pt ⁻¹' K) ∩ Iic b) := by
  have h : ContinuousOn pt.symm (pt '' Iic b) := by
    apply continuousOn_iff_isClosed.mpr
    intro S hs
    refine ⟨_,upper_closed (b := b) (hs.inter isClosed_Iic) inter_subset_right,?_⟩
    ext x
    obtain ⟨y,rfl⟩ := pt.surjective x
    simp only [mem_inter_iff, mem_preimage, Equiv.symm_apply_apply,
      pt.injective.mem_set_image, and_assoc, and_self]
  have hpart := hk.inter_right (upper_closed (isClosed_Iic (a := b)) Subset.rfl)
  have ht := hpart.image_of_continuousOn (h.mono inter_subset_right)
  rw [Equiv.image_symm_eq_preimage, preimage_inter, pt.injective.preimage_image] at ht
  exact ht

private theorem finite_tail {K : Set Space} (hk : IsCompact K) :
    ∃ b ≥ (0 : ℝ), ∃ F : Set ℝ, F.Finite ∧
      ∀ p ∈ K, b < p.val → Int.fract p.val ∈ F := by
  classical
  by_contra! h
  let P (x : Space) := x ∈ K ∧ Int.fract x.val ≠ 0
  let R (x y : Space) := x.val + 1 < y.val ∧ Int.fract x.val ≠ Int.fract y.val
  have next (s : Finset Space) (_ : ∀ x ∈ s, P x) : ∃ y, P y ∧ ∀ x ∈ s, R x y := by
    obtain ⟨b,hb⟩ := (s.finite_toSet.image (fun x ↦ x.val + 1)).bddAbove
    obtain ⟨y,hy,h',hf⟩ := h (max b 0) (le_max_right _ _) _
      ((s.finite_toSet.image (fun x ↦ Int.fract x.val)).insert 0)
    refine ⟨y,⟨hy,fun he ↦ hf (Or.inl he)⟩,fun x hx ↦ ⟨?_,?_⟩⟩
    · exact (hb (mem_image_of_mem _ (show x ∈ (s : Set Space) from hx))).trans_lt
        ((le_max_left _ _).trans_lt h')
    exact fun he ↦ hf (Or.inr ⟨x,hx,he⟩)
  obtain ⟨f,hf,hr⟩ := exists_seq_of_forall_finset_exists P R next
  have hi : Function.Injective (fun n ↦ Int.fract (f n).val) := by
    intro i j he
    by_contra hn
    rcases lt_or_gt_of_ne hn with h'|h'
    · exact (hr _ _ h').2 he
    exact (hr _ _ h').2 he.symm
  have injf : Function.Injective f := fun i j he ↦ hi (by dsimp only; rw [he])
  have missed (x : ℝ) : ∀ᶠ n : ℕ in atTop, pt (x + n) ∉ range f := by
    have eq (i n : ℕ) (he : f i = pt (x + n)) : Int.fract (f i).val = Int.fract x := by
      rw [he]
      exact Int.fract_add_natCast _ _
    by_cases hx : ∃ i, Int.fract (f i).val = Int.fract x
    · obtain ⟨i,hx⟩ := hx
      filter_upwards [(diverge x).eventually (eventually_gt_atTop (f i).val)] with n hn
      rintro ⟨j,hj⟩
      obtain rfl : j = i := hi ((eq _ _ hj).trans hx.symm)
      exact hn.ne (congrArg Space.val hj)
    exact Eventually.of_forall fun _ ⟨i,he⟩ ↦ hx ⟨i,eq _ _ he⟩
  have closed (A : Set Space) (hA : A ⊆ range f) : IsClosed A := by
    apply isOpen_compl_iff.mp
    refine ⟨?_,fun x _ _ ↦ (missed x).mono (fun _ hn hy ↦ hn (hA hy)),?_⟩
    · rw [preimage_compl, isOpen_compl_iff]
      apply Metric.isClosed_of_pairwise_le_dist (show (0 : ℝ) < 1 from zero_lt_one)
      intro x hx y hy hne
      obtain ⟨i,hi⟩ := hA hx
      obtain ⟨j,hj⟩ := hA hy
      have hn : i ≠ j := by rintro rfl; exact hne (pt.injective (hi.symm.trans hj))
      rw [Real.dist_eq]
      rcases lt_or_gt_of_ne hn with h'|h'
      · have h := (hr i j h').1
        rw [hi,hj] at h
        change x + 1 < y at h
        linarith [neg_le_abs (x - y)]
      have h := (hr j i h').1
      rw [hi,hj] at h
      change y + 1 < x at h
      linarith [le_abs_self (x - y)]
    intro _ _
    refine Eventually.of_forall fun n hn ↦ ?_
    obtain ⟨i,hi⟩ := hA hn
    exact (hf i).2 (by rw [hi]; exact Int.fract_natCast _)
  have hd : IsDiscrete (range f) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun A hA ↦ ⟨A,closed _ hA,inter_eq_self_of_subset_left hA⟩
  have he := hk.of_isClosed_subset (closed _ Subset.rfl)
    (range_subset_iff.mpr (fun i ↦ (hf i).1))
  exact infinite_range_of_injective injf (he.finite hd)

private theorem compact_inter_nat {K H : Set Space} (hk : IsCompact K) (hh : IsCompact H) :
    IsCompact ((K ∩ H) ∩ range d) := by
  by_cases h : pt 0 ∈ K ∩ H
  · exact compact_subseq nat_limit ⟨h,0,by simp [d]⟩ inter_subset_right
  by_cases ho : pt 0 ∈ K
  · exact ((compact_trace hh (fun hy ↦ h ⟨ho,hy⟩)).subset
      (fun x (hx : x ∈ ((K ∩ H) ∩ range d)) ↦ ⟨hx.1.2,hx.2⟩)).isCompact
  exact ((compact_trace hk ho).subset
    (fun x (hx : x ∈ ((K ∩ H) ∩ range d)) ↦ ⟨hx.1.1,hx.2⟩)).isCompact

/-- Compact intersections are controlled by a bounded truncation, the natural
numbers and finitely many nonintegral translates of the natural numbers. -/
theorem coherent : CoherentSpace Space := by
  constructor
  intro K H hk _ hh _
  obtain ⟨b,hb,F,hF,h⟩ := finite_tail hk
  let A := pt '' (((pt ⁻¹' K) ∩ Iic b) ∩ ((pt ⁻¹' H) ∩ Iic b))
  have hA : IsCompact A :=
    ((truncation hk b).inter_right (truncation hh b).isClosed).image continuous_pt
  let B := (K ∩ H) ∩ range d
  let T (c : ℝ) := (K ∩ H) ∩ range (fun n : ℕ ↦ pt (c + n))
  let G := {c ∈ F | Int.fract c ≠ 0}
  have hG : G.Finite := hF.subset fun _ hx ↦ hx.1
  have hc : IsCompact (⋃ c ∈ G, T c) :=
    hG.isCompact_biUnion (fun _ hc ↦ compact_coset hc.2 inter_subset_right)
  have he : K ∩ H = A ∪ B ∪ ⋃ c ∈ G, T c := by
    ext p
    obtain ⟨x,rfl⟩ := pt.surjective p
    constructor
    · intro hx
      rcases le_or_gt x b with he|he
      · exact Or.inl (Or.inl ⟨x,⟨⟨hx.1,he⟩,hx.2,he⟩,rfl⟩)
      have hx' : Int.fract x + (⌊x⌋₊ : ℝ) = x := by
        rw [natCast_floor_eq_intCast_floor (hb.trans he.le)]
        exact Int.fract_add_floor _
      by_cases hz : Int.fract x = 0
      · rw [hz,zero_add] at hx'
        exact Or.inl (Or.inr ⟨hx,⌊x⌋₊,congrArg pt hx'⟩)
      refine Or.inr (mem_iUnion₂.mpr ⟨Int.fract x,⟨h _ hx.1 he,?_⟩,hx,⌊x⌋₊,congrArg pt hx'⟩)
      rwa [Int.fract_eq_self.mpr ⟨Int.fract_nonneg _,Int.fract_lt_one _⟩]
    rintro (ha|ht)
    · rcases ha with ha|ha
      · have h' := pt.injective.mem_set_image.mp ha
        exact ⟨h'.1.1,h'.2.1⟩
      exact ha.1
    obtain ⟨_,_,hs⟩ := mem_iUnion₂.mp ht
    exact hs.1
  rw [he]
  exact (hA.union (compact_inter_nat hk hh)).union hc

end TopologyByExample.FilteredTranslates
