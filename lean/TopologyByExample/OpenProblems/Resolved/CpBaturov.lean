/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.StickyFamilies
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# Countable extent implies Lindelöf for subspaces of Cₚ(K)

This is the countable-extent case of Baturov's theorem for compact K.
We use the method of R. Z. Buzyakova as presented in G. Gruenhage,
*A note on D-spaces*, Proposition 2.6, https://arxiv.org/abs/math/0503275 .

When x lies in the closure of D, every pair of points of K distinguished
by x is already distinguished by a member of D. Compactness therefore
lets a finite sample F from D distinguish each prescribed evaluation point
from a closed set of unwanted arguments. Countable bases in ℝ and ℝ^F
then give the countably many tests for the sticky-set argument.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpBaturov

variable {K X : Type} [TopologicalSpace K] [CompactSpace K] [TopologicalSpace X]
  (e : X → K → ℝ) (hi : IsInducing e) (hc : ∀ x, Continuous (e x))

private def proj (F : Set X) (t : K) : F → ℝ := fun d ↦ e d.val t

omit [TopologicalSpace X] [CompactSpace K] in
include hc in
private theorem cont (F : Set X) : Continuous (proj e F) :=
  continuous_pi fun d ↦ hc d.val

include hi hc in
private theorem separate {D : Set X} {x : X} (hx : x ∈ closure D) (s : K)
    {V : Set ℝ} (hv : IsOpen V) (hs : e x s ∈ V) :
    ∃ F : Set X, F ⊆ D ∧ F.Finite ∧ ∀ t, proj e F t = proj e F s → e x t ∈ V := by
  let B := (e x ⁻¹' V)ᶜ
  have hb : IsCompact B := (hv.preimage (hc x)).isClosed_compl.isCompact
  let W (d : X) := {t : K | e d t ≠ e d s}
  have hw (d : X) : IsOpen (W d) := isOpen_ne_fun (hc d) continuous_const
  have cov : B ⊆ ⋃ d ∈ D, W d := by
    intro t ht
    have h : e x t ≠ e x s := fun he ↦ ht (show e x t ∈ V by rwa [he])
    have ev (k : K) : Continuous (fun d ↦ e d k) := (continuous_apply k).comp hi.continuous
    obtain ⟨d, hd, hd'⟩ := mem_closure_iff.mp hx _ (isOpen_ne_fun (ev t) (ev s)) h
    exact mem_iUnion₂.mpr ⟨d, hd', hd⟩
  obtain ⟨F, hF, hf, h⟩ := hb.elim_finite_subcover_image (fun d _ ↦ hw d) cov
  refine ⟨F, hF, hf, fun t he ↦ ?_⟩
  by_contra ht
  obtain ⟨d, hd, hdt⟩ := mem_iUnion₂.mp (h ht)
  exact hdt (congrFun he ⟨d, hd⟩)

private def atom (F : Set X) (U : Set (F → ℝ)) (V : Set ℝ) : Set X :=
  {g | ∀ t, proj e F t ∈ U → e g t ∈ V}

private noncomputable def atoms (F : Set X) [Finite F] : Set (Set X) :=
  image2 (atom e F) (countableBasis (F → ℝ)) (countableBasis ℝ)

open Classical in
private noncomputable def tests (N : X → Set X) (F : Set X) : Set (Set X) :=
  if h : F.Finite then
    let _ := h.to_subtype
    (fun L ↦ {x | x ∈ ⋂₀ L ∧ ⋂₀ L ⊆ N x}) '' {L | L.Finite ∧ L ⊆ atoms e F}
  else ∅

omit [TopologicalSpace X] in
include hc in
private theorem find_atom {x : X} {F : Set X} [Finite F] (s : K) {V : Set ℝ}
    (hv : V ∈ countableBasis ℝ) (hs : ∀ t, proj e F t = proj e F s → e x t ∈ V) :
    ∃ T ∈ atoms e F, x ∈ T ∧ ∀ g ∈ T, e g s ∈ V := by
  let A := proj e F '' (e x ⁻¹' V)ᶜ
  have op : IsOpen Aᶜ :=
    (((isOpen_of_mem_countableBasis hv).preimage (hc x)).isClosed_compl.isCompact.image
      (cont e hc F)).isClosed.isOpen_compl
  have avoid : proj e F s ∈ Aᶜ := by
    rintro ⟨t, ht, eq⟩
    exact ht (hs t eq)
  obtain ⟨U, hu, hsu, hu'⟩ := (isBasis_countableBasis _).exists_subset_of_mem_open avoid op
  refine ⟨atom e F U V, ⟨U, hu, V, hv, rfl⟩, ?_, fun g hg ↦ hg s hsu⟩
  intro t ht
  by_contra hn
  exact hu' ht (mem_image_of_mem _ hn)

include hi hc in
private theorem find_test {D : Set X} {x : X} (hx : x ∈ closure D)
    (N : X → Set X) (ho : IsOpen (N x)) (hn : x ∈ N x) :
    ∃ F : Set X, F.Finite ∧ F ⊆ D ∧ ∃ T ∈ tests e N F, x ∈ T := by
  classical
  obtain ⟨U, hu, eq⟩ := hi.isOpen_iff.mp ho
  obtain ⟨S, W, hw, hs⟩ := isOpen_pi_iff.mp hu (e x) (show x ∈ e ⁻¹' U by rwa [eq])
  have select (s : S) : ∃ V ∈ countableBasis ℝ, V ⊆ W s.val ∧
      ∃ F : Set X, F ⊆ D ∧ F.Finite ∧ ∀ t, proj e F t = proj e F s.val → e x t ∈ V := by
    obtain ⟨V, hv, hxv, hv'⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
      (hw _ s.property).2 (hw _ s.property).1
    exact ⟨V, hv, hv', separate e hi hc hx s.val (isOpen_of_mem_countableBasis hv) hxv⟩
  choose V hv hv' A ha ha' sep using select
  let F := ⋃ s, A s
  have hf : F.Finite := finite_iUnion ha'
  have := hf.to_subtype
  have point (s : S) : ∃ T ∈ atoms e F, x ∈ T ∧ ∀ g ∈ T, e g s.val ∈ V s := by
    apply find_atom e hc s.val (hv s)
    intro t he
    apply sep s t
    funext d
    exact congrFun he ⟨d.val, mem_iUnion.mpr ⟨s, d.property⟩⟩
  choose T ht hxt ht' using point
  refine ⟨F, hf, iUnion_subset ha, {g | g ∈ ⋂₀ range T ∧ ⋂₀ range T ⊆ N g}, ?_, ?_, ?_⟩
  · rw [tests, dite_eq_left hf]
    exact ⟨range T, ⟨finite_range _, range_subset_iff.mpr ht⟩, rfl⟩
  · exact mem_sInter.mpr (forall_mem_range.mpr hxt)
  intro g hg
  rw [← eq]
  exact hs fun t ht ↦ hv' ⟨t, ht⟩ (ht' ⟨t, ht⟩ g (mem_sInter.mp hg _ (mem_range_self _)))

include hi hc in
/-- The countable case of Baturov's theorem for a space of real-valued
continuous functions with the pointwise topology over a compact domain. -/
public theorem lindelof [T1Space X]
    (he : ∀ D : Set X, IsClosed D → IsDiscrete D → D.Countable) : LindelofSpace X := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hu hcov ↦ ?_⟩
  choose j hj using fun x ↦ mem_iUnion.mp (hcov (mem_univ x))
  let N (x) := U (j x)
  have count (F : Set X) (h : F.Finite) : (tests e N F).Countable := by
    have := h.to_subtype
    rw [tests, dite_eq_left h]
    exact (countable_ofPred_finite_subset
      ((countable_countableBasis (F → ℝ)).image2 (countable_countableBasis ℝ) (atom e F))).image _
  have close (F : Set X) (T : Set X) (h : T ∈ tests e N F) : ∀ x ∈ T, T ⊆ N x := by
    rw [tests] at h
    split at h
    · obtain ⟨L, _, rfl⟩ := h
      exact fun _ h' _ h'' ↦ h'.2 h''.1
    exact h.elim
  obtain ⟨D, hd, hdn⟩ := Sticky.countable_cover (N := N) (fun x ↦ hu (j x)) hj he
    (tests e N) count close (fun _ _ hx ↦ find_test e hi hc hx N (hu _) (hj _))
  refine ⟨j '' D, hd.image _, fun x _ ↦ ?_⟩
  obtain ⟨y, hy, hx⟩ := hdn x
  exact mem_iUnion₂.mpr ⟨j y, mem_image_of_mem _ hy, hx⟩

end TopologyByExample.OpenProblems.Resolved.CpBaturov
