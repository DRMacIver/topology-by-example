/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle012
import all TopologyByExample.Spaces.LeafBundle012
public import TopologyByExample.Theorems.AttachedLineTests
public import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Topology.Sequences

/-!
# A ladder converging to every point

Keep only those nonempty opens of the stationary limits space whose traces on
one distinguished ladder belong to a fixed free filter. Both the cofinite
filter and a free ultrafilter give compact spaces with closed retracts.
The two choices separate different compact tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.CoveredLadder

open OrdinalCombinatorics StationaryLimits

/-- The least countable ordinal supplies the initial stage. -/
local instance : OrderBot Stage := WellFoundedLT.toOrderBot Stage

/-- The stationary limits space has uncountably many points. -/
theorem old_uncountable : ¬ (univ : Set StationaryLimits.Space).Countable := by
  intro h
  exact uncountable_of_isStationary IsStationary.univ (by
    simpa only [preimage_univ] using h.preimage point.injective)

/-- The distinguished limit stage. -/
def stage : LimitStage := (ladder old_uncountable ⊥ ⊥).choose

/-- The distinguished ladder. -/
def L : Ladder stage.val := Classical.choice (exists_ladder stage)

/-- Use the cofinite filter for the first variant, a free ultrafilter for the second. -/
def filt (u : Bool) : Filter ℕ := if u then (hyperfilter ℕ).toFilter else atTop

private theorem filt_le (u : Bool) : filt u ≤ atTop := by
  cases u
  · exact le_rfl
  · exact Nat.hyperfilter_le_atTop

instance (u : Bool) : (filt u).NeBot := by
  cases u <;> simp only [filt, Bool.false_eq_true, ↓reduceIte] <;> infer_instance

/-- The underlying set of countable ordinals, with the coarsened topology. -/
structure Space (u : Bool) where
  /-- The corresponding point in the stationary limits space. -/
  base : StationaryLimits.Space

/-- The identity from the old topology to the coarsening. -/
def wrap (u : Bool) : StationaryLimits.Space ≃ Space u :=
  ⟨Space.mk, Space.base, fun _ ↦ rfl, fun _ ↦ rfl⟩

/-- Points indexed by ordinals. -/
def pt (u : Bool) : Stage ≃ Space u := point.trans (wrap u)

instance (u : Bool) : Nontrivial (Space u) := (wrap u).injective.nontrivial

/-- Points of the distinguished ladder. -/
def row (u : Bool) := pt u ∘ L.point

private theorem inj (u : Bool) : Function.Injective (row u) :=
  (pt u).injective.comp L.strictMono.injective

instance (u : Bool) : TopologicalSpace (Space u) where
  IsOpen U := IsOpen (wrap u ⁻¹' U) ∧ ∀ x ∈ U, ∀ᶠ n in filt u, row u n ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ mem_univ _⟩
  isOpen_inter _ _ h g := ⟨h.1.inter g.1, fun x hx ↦ (h.2 x hx.1).and (g.2 x hx.2)⟩
  isOpen_sUnion s h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1
    rintro x ⟨U,hU,hx⟩
    exact ((h U hU).2 _ hx).mono fun _ hn ↦ mem_sUnion_of_mem hn hU

private theorem continuous_wrap (u : Bool) : Continuous (wrap u) :=
  continuous_def.mpr fun _ h ↦ h.1

instance (u : Bool) : T1Space (Space u) := by
  constructor
  intro x
  obtain ⟨a,rfl⟩ := (pt u).surjective x
  apply isOpen_compl_iff.mp
  refine ⟨((finite_singleton _).preimage (wrap u).injective.injOn).isClosed.isOpen_compl, ?_⟩
  exact fun _ _ ↦ ((avoid L a).filter_mono (filt_le u)).mono
    fun _ hn h ↦ hn ((pt u).injective h)

variable {u : Bool}

private theorem all_limits (x : Space u) : Tendsto (row u) (filt u) (𝓝 x) :=
  tendsto_nhds.mpr fun _ ho hu ↦ ho.2 x hu

/-- Both coarsenings are compact. -/
theorem compact_space (u : Bool) : CompactSpace (Space u) := by
  let := StationaryLimits.compact
  exact (wrap u).surjective.compactSpace (continuous_wrap u)

/-- Two nonempty opens have a common point on the distinguished ladder. -/
theorem hyperconnected (u : Bool) : PreirreducibleSpace (Space u) := by
  rw [preirreducibleSpace_iff_open_dense]
  rintro U ho ⟨x,hx⟩ y
  exact mem_closure_of_tendsto (all_limits y) (ho.2 x hx)

private theorem hull_closed {b : Stage} (M : Ladder b) (S : Set Stage)
    (hS : S ⊆ range M.point) (hmiss : ∀ᶠ n in filt u, L.point n ∉ S) :
    IsClosed (pt u '' insert b (insert (label b) S)) := by
  apply isOpen_compl_iff.mp
  constructor
  · rw [preimage_compl, pt, Equiv.coe_trans, image_comp, (wrap u).injective.preimage_image]
    exact (hull M S hS).isOpen_compl
  intro _ _
  filter_upwards [hmiss, (avoid L b).filter_mono (filt_le u),
    (avoid L (label b)).filter_mono (filt_le u)] with n hn hb hc
  intro h
  rcases (pt u).injective.mem_set_image.mp h with h|h|h
  · exact hb h
  · exact hc h
  exact hn h

private theorem uncountable : ¬ (univ : Set (Space u)).Countable :=
  fun h ↦ old_uncountable (h.preimage (wrap u).injective)

/-- If an idempotent map has uncountable range then it fixes every point, since
each point is the label of a ladder in the range disjoint from its image. -/
theorem retractions (f : Space u → Space u) (hf : Continuous f)
    (hi : ∀ z, f (f z) = f z) : (∃ z, ∀ x, f x = z) ∨ f = id := by
  by_cases hc : (range f).Countable
  · left
    by_contra! h
    have hk (z : Space u) : ((f ∘ wrap u) ⁻¹' {z}).Countable := by
      apply closed_countable (isClosed_singleton.preimage (hf.comp (continuous_wrap u)))
      obtain ⟨x,hx⟩ := h z
      obtain ⟨y,rfl⟩ := (wrap u).surjective x
      exact fun he ↦ hx (show y ∈ (f ∘ wrap u) ⁻¹' {z} by rw [he]; trivial)
    apply old_uncountable
    apply (hc.biUnion (fun z _ ↦ hk z)).mono
    exact fun x _ ↦ mem_iUnion₂.mpr ⟨_, mem_range_self (wrap u x), rfl⟩
  right
  funext z
  obtain ⟨x,rfl⟩ := (pt u).surjective z
  have hc' : ¬ (wrap u ⁻¹' (range f \ {f (pt u x)})).Countable := by
    intro h
    have h' := h.image (wrap u)
    rw [(wrap u).surjective.image_preimage] at h'
    exact hc ((h'.insert _).mono (fun y hy ↦ (em (y = f (pt u x))).imp_right fun he ↦
      ⟨hy,he⟩))
  obtain ⟨a,M,ha,he,hM⟩ := ladder hc' x (max stage.val ((pt u).symm (f (pt u x))))
  have ht := ((hf.comp (continuous_wrap u)).tendsto _).comp (conv (a := a) M (Or.inr he.symm))
  have hm : f (pt u x) ∈ pt u '' insert a.val (insert (label a.val) (range M.point)) := by
    have hs := (miss M L ((le_max_left _ _).trans_lt ha).ne').filter_mono (filt_le u)
    apply (hull_closed M _ Subset.rfl hs).mem_of_tendsto ht
    refine Eventually.of_forall fun i ↦ ?_
    obtain ⟨y,hy⟩ := (hM (mem_range_self i)).1
    change f (wrap u ((point ∘ M.point) i)) ∈ _
    rw [← hy, hi, hy]
    exact mem_image_of_mem _ (Or.inr (Or.inr (mem_range_self i)))
  obtain ⟨y,hy,h⟩ := hm
  rcases hy with rfl | rfl | ⟨i,rfl⟩
  · exact (((le_max_right _ _).trans_lt ha).ne ((pt u).eq_symm_apply.mpr h).symm).elim
  · exact h.symm.trans (congrArg (pt u) he)
  exact ((hM (mem_range_self i)).2 h).elim

/-- Every retract is closed. -/
theorem closed_retracts (u : Bool) : ClosedRetracts (Space u) := by
  constructor
  intro A f hf ha h
  rcases retractions f hf (fun x ↦ h (ha x)) with ⟨z,hz⟩ | rfl
  · have he : A = {z} := by
      ext x
      exact ⟨fun hx ↦ (h hx).symm.trans (hz x), fun hx ↦ by
        have : x = z := hx
        exact (hz x).trans this.symm ▸ ha x⟩
    rw [he]
    exact isClosed_singleton
  rw [Set.eq_univ_of_forall ha]
  exact isClosed_univ

/-- With the cofinite filter the topology is determined by the old sequences
together with the distinguished ladder converging to every point. -/
theorem sequential : SequentialSpace (Space false) := by
  constructor
  intro A hA
  apply isOpen_compl_iff.mp
  have he {x} (hx : x ∉ A) {s : ℕ → Space false} (h : Tendsto s atTop (𝓝 x)) :
      ∀ᶠ n in atTop, s n ∉ A := by
    by_contra hn
    have hf : ∃ᶠ n in atTop, s n ∈ A := hn
    obtain ⟨φ,hφ,hs⟩ := extraction_of_frequently_atTop hf
    exact hx (hA (x := s ∘ φ) hs (h.comp hφ.tendsto_atTop))
  refine ⟨?_, fun _ hx ↦ he hx (all_limits _)⟩
  intro a M x hx h
  exact he h (((continuous_wrap false).tendsto _).comp (conv (a := a) M hx))

private theorem not_closed {A : Set (Space u)} (hA : A.Countable)
    (h : range (row u) ⊆ A) : ¬ IsClosed A := by
  intro hc
  apply uncountable (u := u)
  exact hA.mono fun x _ ↦ hc.mem_of_tendsto (all_limits x)
    (Eventually.of_forall fun n ↦ h (mem_range_self n))

private theorem finite_trace (K : Set (Space false)) [T2Space K] :
    (row false ⁻¹' K).Finite := by
  have he : ∀ᶠ n in atTop, row false n ∉ K := by
    by_contra hn
    have hf : ∃ᶠ n in atTop, row false n ∈ K := hn
    obtain ⟨φ,hφ,hK⟩ := extraction_of_frequently_atTop hf
    let s : ℕ → K := fun n ↦ ⟨row false (φ n), hK n⟩
    have ht (x : K) : Tendsto s atTop (𝓝 x) :=
      tendsto_subtype_rng.mpr ((all_limits x.val).comp hφ.tendsto_atTop)
    have h := tendsto_nhds_unique (ht (s 0)) (ht (s 1))
    exact Nat.zero_ne_one (hφ.injective (inj false (congrArg Subtype.val h)))
  rw [← Nat.cofinite_eq_atTop] at he
  simpa only [eventually_cofinite, not_not, preimage] using he

/-- With the cofinite filter the ladder itself passes every compact Hausdorff
subspace test, although it is dense and proper. -/
theorem not_three : ¬ CompactTests.KThree (Space false) := by
  intro h
  apply not_closed (countable_range (row false)) Subset.rfl
  apply h.out
  intro K _ _
  have hf := (finite_trace K).image (row false)
  apply Set.Finite.isClosed
  apply (hf.preimage Subtype.val_injective.injOn).subset
  rintro x ⟨n,hn⟩
  exact ⟨n, show row false n ∈ K by rw [hn]; exact x.property,hn⟩

/-- The two old limits of the distinguished ladder. -/
def ends : Set (Space true) := {pt true stage.val, pt true (label stage.val)}

private theorem finite_ends : ends.Finite := (finite_singleton _).insert _

private theorem split {S : Set ℕ} (hS : S.Infinite) :
    ∃ T ⊆ S, T.Infinite ∧ Tᶜ ∈ hyperfilter ℕ := by
  let e : ℕ → ℕ := Subtype.val ∘ hS.natEmbedding
  have he : Function.Injective e := Subtype.val_injective.comp hS.natEmbedding.injective
  let A := range (fun n ↦ e (2 * n))
  let B := range (fun n ↦ e (2 * n + 1))
  by_cases h : A ∈ hyperfilter ℕ
  · refine ⟨B, range_subset_iff.mpr (fun n ↦ (hS.natEmbedding _ (2 * n + 1)).property),
      infinite_range_of_injective (fun n m h ↦ ?_), ?_⟩
    · have := he h
      omega
    apply mem_of_superset h
    rintro _ ⟨n,rfl⟩ ⟨m,hm⟩
    have := he hm
    omega
  refine ⟨A, range_subset_iff.mpr (fun n ↦ (hS.natEmbedding _ (2 * n)).property),
    infinite_range_of_injective (fun n m h ↦ ?_), Ultrafilter.compl_mem_iff_notMem.mpr h⟩
  have := he h
  omega

private theorem small_closed {T : Set ℕ} (ht : Tᶜ ∈ hyperfilter ℕ)
    {A : Set (Space true)} (h : A ⊆ row true '' T) : IsClosed (ends ∪ A) := by
  let S := L.point '' (row true ⁻¹' A)
  have hm : ∀ᶠ n in filt true, L.point n ∉ S := by
    have hh : ∀ᶠ n in filt true, n ∉ T := ht
    filter_upwards [hh] with n hn
    intro h'
    have ha : row true n ∈ A := L.strictMono.injective.mem_set_image.mp h'
    exact hn ((inj true).mem_set_image.mp (h ha))
  have hc := hull_closed L S (image_subset_range _ _) hm
  have hs : pt true '' S = A := by
    rw [show S = L.point '' (row true ⁻¹' A) from rfl, ← image_comp]
    exact image_preimage_eq_of_subset (h.trans (image_subset_range _ _))
  rw [image_insert_eq, image_insert_eq, hs] at hc
  simpa [ends, insert_union, singleton_union] using hc

private theorem compact_trace {K : Set (Space true)} (hk : IsCompact K)
    (hd : K ⊆ endsᶜ) : (K ∩ (ends ∪ range (row true))).Finite := by
  have hs : (row true ⁻¹' K).Finite := by
    by_contra hi
    obtain ⟨T,hT,ht,hc⟩ := split hi
    let E := row true '' T
    have hkE : E ⊆ K := image_subset_iff.mpr hT
    have hdE : IsDiscrete E := by
      apply isDiscrete_iff_forall_mem_exists_isClosed.mpr
      intro A hA
      refine ⟨_,small_closed hc hA,?_⟩
      ext x
      exact ⟨fun hx ↦ hx.1.resolve_left (hd (hkE hx.2)), fun hx ↦ ⟨Or.inr hx,hA hx⟩⟩
    have hkc := hk.inter_right (small_closed hc (show E ⊆ row true '' T from Subset.rfl))
    have he : K ∩ (ends ∪ E) = E := by
      ext x
      exact ⟨fun hx ↦ hx.2.resolve_left (hd hx.1), fun hx ↦ ⟨hkE hx,Or.inr hx⟩⟩
    rw [he] at hkc
    exact (ht.image (inj true).injOn) (hkc.finite hdE)
  apply (hs.image (row true)).subset
  rintro x ⟨hx,h⟩
  obtain ⟨n,rfl⟩ := h.resolve_left (hd hx)
  exact ⟨n,hx,rfl⟩

/-- With a free ultrafilter, even compact Hausdorff domain tests miss
the failure of closedness of the ladder with its two old limits. -/
theorem not_two : ¬ CompactlyGeneratedSpace (Space true) := by
  intro h
  refine not_closed (finite_ends.countable.union (countable_range (row true))) subset_union_right ?_
  apply CompactlyGeneratedSpace.isClosed'
  intro Z _ _ _ f hf
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro z hz
  have hz' : z ∈ f ⁻¹' endsᶜ := fun hy ↦ hz (Or.inl hy)
  obtain ⟨C,hm,hc,hs⟩ := exists_mem_nhds_isClosed_subset
    ((finite_ends.isClosed.isOpen_compl.preimage hf).mem_nhds hz')
  have ht := compact_trace (hc.isCompact.image hf) (image_subset_iff.mpr hs)
  have hu := (ht.isClosed.preimage hf).isOpen_compl.mem_nhds
    (x := z) (fun hy ↦ hz hy.2)
  exact mem_of_superset (inter_mem hm hu) fun y hy h ↦ hy.2 ⟨mem_image_of_mem _ hy.1,h⟩

end TopologyByExample.CoveredLadder
