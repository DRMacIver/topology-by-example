/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A quotient of a locally compact metrizable space by a partition into pairs and singletons

Take Cantor rows and add an anchor for each point of Cantor space coding a sequence
of distinct row labels. Identify the non-limit terms in a convergent sequence for
each anchor with its point in the indicated rows. The code allows arbitrary finite
changes, so every prescribed sequence has anchors in every nonempty open patch.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Function Topology TopologicalSpace Filter
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Resolved.CantorRows

/-- Cantor space, used both to index the rows and as the common model for each row. -/
public abbrev K := ℕ → Bool

/-- Read the eventual bit on the track indexed by the pair of coordinates. -/
@[expose] public noncomputable def decode (p : K) (n : ℕ) : K := by
  classical
  exact fun i ↦ decide (∀ᶠ k : ℕ in atTop, p (Nat.pair (Nat.pair n i) k) = true)

/-- An anchor records an injective sequence of rows. -/
public abbrev A := {p : K // Injective (decode p)}

/-- Every sequence of distinct labels has a code in any prescribed nonempty open set. -/
public theorem codes {s : ℕ → K} (hs : Injective s) {U : Set K} (hu : IsOpen U)
    (hne : U.Nonempty) : ∃ a : A, a.val ∈ U ∧ decode a.val = s := by
  classical
  obtain ⟨q, hq⟩ := hne
  obtain ⟨I, V, hv, hsub⟩ := isOpen_pi_iff.mp hu q hq
  let p : K := fun m ↦
    if m ∈ I then q m else s m.unpair.1.unpair.1 m.unpair.1.unpair.2
  have hp : p ∈ U := by
    apply hsub
    intro m hm
    simpa [p, show m ∈ I from hm] using (hv m hm).2
  have he : decode p = s := by
    funext n i
    have ht : ∀ᶠ k : ℕ in atTop, p (Nat.pair (Nat.pair n i) k) = s n i := by
      filter_upwards [eventually_gt_atTop (I.sup id)] with k hk
      have hn : Nat.pair (Nat.pair n i) k ∉ I := fun h ↦
        (not_lt_of_ge (le_trans (Nat.right_le_pair _ _) (Finset.le_sup (f := id) h))) hk
      simp [p, hn]
    have hiff : (∀ᶠ k : ℕ in atTop, p (Nat.pair (Nat.pair n i) k) = true) ↔
        s n i = true := by
      constructor
      · intro h
        obtain ⟨k, he, ht⟩ := (ht.and h).exists
        exact he.symm.trans ht
      · exact fun he ↦ ht.mono fun _ hk ↦ hk.trans he
    simp [decode, hiff]
  exact ⟨⟨p, he.symm ▸ hs⟩, hp, he⟩

/-- Ordinary points on a row or limits of transversal sequences. -/
public inductive X where
  | row (j p : K)
  | anchor (a : A)

open X

/-- The term with index `n` on the sequence for `a`. -/
@[expose] public noncomputable def term (a : A) (n : ℕ) : X :=
  row (decode a n) a

/-- The source of the quotient. -/
public abbrev M := (Σ _ : K, K) ⊕ Σ _ : A, OnePoint ℕ

private theorem metric : MetrizableSpace M := by
  have : SecondCountableTopology (OnePoint ℕ) :=
    (onePointHomeomorphWithTop ℕ).isEmbedding.secondCountableTopology
  have : MetrizableSpace (OnePoint ℕ) := metrizableSpace_of_t3_secondCountable _
  have : IsCompletelyMetrizableSpace (OnePoint ℕ) := by
    let := TopologicalSpace.metrizableSpaceMetric (OnePoint ℕ)
    infer_instance
  infer_instance

private theorem locCompact : LocallyCompactSpace M := by
  have := metric
  have : WeaklyLocallyCompactSpace M := by
    constructor
    rintro (⟨j, p⟩ | ⟨a, t⟩)
    · let f : K → M := Sum.inl ∘ Sigma.mk (β := fun _ : K ↦ K) j
      have hf : IsOpenEmbedding f := IsOpenEmbedding.inl.comp .sigmaMk
      exact ⟨range f, isCompact_range hf.continuous, hf.isOpen_range.mem_nhds (mem_range_self p)⟩
    · let f : OnePoint ℕ → M := Sum.inr ∘ Sigma.mk (β := fun _ : A ↦ OnePoint ℕ) a
      have hf : IsOpenEmbedding f := IsOpenEmbedding.inr.comp .sigmaMk
      exact ⟨range f, isCompact_range hf.continuous, hf.isOpen_range.mem_nhds (mem_range_self t)⟩
  infer_instance

/-- Restriction of the projection to a convergent sequence. -/
@[expose] public noncomputable def arm (a : A) : OnePoint ℕ → X :=
  OnePoint.rec (anchor a) (term a)

/-- Attach the isolated terms of the convergent sequences to their rows. -/
@[expose] public noncomputable def proj : M → X
  | .inl ⟨j, p⟩ => row j p
  | .inr ⟨a, t⟩ => arm a t

/-- Give the union the quotient topology from the rows and convergent sequences. -/
public noncomputable instance : TopologicalSpace X := coinduced proj inferInstance

private theorem inj_right : Injective (fun y ↦ proj (.inr y)) := by
  rintro ⟨a, t⟩ ⟨b, u⟩ h
  cases t using OnePoint.rec <;> cases u using OnePoint.rec
  · change anchor a = anchor b at h
    rw [anchor.inj h]
  · cases h
  · cases h
  · rename_i m n
    change row (decode a m) a = row (decode b n) b at h
    obtain ⟨hr, hp⟩ := row.inj h
    obtain rfl : a = b := Subtype.ext hp
    rw [a.property hr]

private theorem finite_fibre (x : X) : (proj ⁻¹' {x}).Finite := by
  have hi : Injective (fun y ↦ proj (.inl y)) := by
    rintro ⟨j, p⟩ ⟨k, q⟩ h
    change row j p = row k q at h
    obtain ⟨rfl, rfl⟩ := row.inj h
    rfl
  have hl := ((finite_singleton x).preimage hi.injOn).image (Sum.inl (β := Σ _ : A, OnePoint ℕ))
  have hr := ((finite_singleton x).preimage inj_right.injOn).image
    (Sum.inr (α := Σ _ : K, K))
  apply (hl.union hr).subset
  rintro (y | y) h
  · exact Or.inl ⟨y, h, rfl⟩
  · exact Or.inr ⟨y, h, rfl⟩

/-- A finite-to-one quotient map from a locally compact metrizable space. -/
public theorem presentation :
    ∃ (D : Type) (_ : TopologicalSpace D) (f : D → X),
      LocallyCompactSpace D ∧ MetrizableSpace D ∧ IsQuotientMap f ∧
        ∀ x, IsCompact (f ⁻¹' {x}) := by
  refine ⟨M, inferInstance, proj, locCompact, metric, ⟨⟨rfl⟩, ?_⟩, fun x ↦
    (finite_fibre x).isCompact⟩
  rintro (⟨j, p⟩ | ⟨a⟩)
  · exact ⟨.inl ⟨j, p⟩, rfl⟩
  · exact ⟨.inr ⟨a, ∞⟩, rfl⟩

/-- The topology is determined separately by the rows and the convergent sequences. -/
public theorem open_iff (U : Set X) :
    IsOpen U ↔ (∀ j, IsOpen (row j ⁻¹' U)) ∧
      ∀ a, anchor a ∈ U → ∀ᶠ n : ℕ in cofinite, term a n ∈ U := by
  change IsOpen (proj ⁻¹' U) ↔ _
  rw [isOpen_sum_iff, isOpen_sigma_iff, isOpen_sigma_iff]
  refine and_congr_right fun _ ↦ forall_congr' fun a ↦ ?_
  rw [OnePoint.isOpen_def, and_iff_left (isOpen_discrete _)]
  exact imp_congr_right fun _ ↦ ⟨fun h ↦ h.finite_of_discrete, fun h ↦
    Set.Finite.isCompact h⟩

/-- A row is embedded continuously. -/
public theorem row_continuous (j : K) : Continuous (row j) :=
  continuous_def.mpr fun U hu ↦ ((open_iff U).mp hu).1 j

/-- Points are closed since each fibre is compact. -/
public instance : T1Space X := by
  obtain ⟨D, _, f, -, hm, hq, hc⟩ := presentation
  exact ⟨fun x ↦ hq.isClosed_preimage.mp (hc x).isClosed⟩

/-- A clopen subset of a row is clopen in the quotient. -/
public theorem row_clopen (j : K) {V : Set K} (hv : IsClopen V) :
    IsClopen (row j '' V) := by
  have ht (k : K) : IsClopen (row k ⁻¹' (row j '' V)) := by
    by_cases hk : j = k
    · subst k
      have hi : Injective (row j) := fun _ _ h ↦ (row.inj h).2
      rwa [preimage_image_eq _ hi]
    · have he : row k ⁻¹' (row j '' V) = ∅ := by
        ext p
        simp [hk]
      rw [he]
      exact isClopen_empty
  refine ⟨isOpen_compl_iff.mp ((open_iff _).mpr ⟨fun k ↦ (ht k).isClosed.isOpen_compl, ?_⟩),
    (open_iff _).mpr ⟨fun k ↦ (ht k).isOpen, ?_⟩⟩
  · intro a _
    filter_upwards [((finite_singleton j).preimage a.property.injOn).eventually_cofinite_notMem]
      with n hn
    rintro ⟨p, -, h⟩
    exact hn (row.inj h).1.symm
  · rintro a ⟨p, -, h⟩
    cases h

/-- Each whole row is clopen. -/
public theorem row_range (j : K) : IsClopen (range (row j)) := by
  simpa only [image_univ] using row_clopen j isClopen_univ

/-- In a given open set take a clopen subset, retaining the specified point
if present, and impose agreement on the first `n` coordinates. -/
private theorem patch (p : K) (n : ℕ) {U : Set K} (hu : IsOpen U) :
    ∃ V : Set K, IsClopen V ∧ V ⊆ U ∧ (p ∈ U → p ∈ V) ∧
      ∀ q ∈ V, ∀ i < n, q i = p i := by
  by_cases hp : p ∈ U
  · obtain ⟨I, W, hw, hsub⟩ := isOpen_pi_iff.mp hu p hp
    let S := (I : Set ℕ) ∪ Iio n
    let V := ⋂ i ∈ S, (fun q : K ↦ q i) ⁻¹' {p i}
    have hf : S.Finite := I.finite_toSet.union (finite_Iio _)
    refine ⟨V, hf.isClopen_biInter (fun i _ ↦
      (isClopen_discrete {p i}).preimage (continuous_apply _)), ?_, ?_, ?_⟩
    · intro q hq
      apply hsub
      intro i hi
      have he : q i = p i := mem_iInter₂.mp hq i (Or.inl hi)
      rw [he]
      exact (hw i hi).2
    · exact fun _ ↦ mem_iInter₂.mpr fun _ _ ↦ rfl
    · exact fun q hq i hi ↦ mem_iInter₂.mp hq i (Or.inr hi)
  · exact ⟨∅, isClopen_empty, empty_subset _, by simp [hp], by simp⟩

private theorem anchor_patch (a : A) {U : Set X} (hu : IsOpen U) (ha : anchor a ∈ U) :
    ∃ N : Set X, IsClopen N ∧ anchor a ∈ N ∧ N ⊆ U := by
  obtain ⟨hr, ht⟩ := (open_iff U).mp hu
  choose V hv hsub hmem hbits using fun n ↦ patch a.val n (hr (decode a n))
  let N := {anchor a} ∪ ⋃ n, row (decode a n) '' V n
  have trace (j : K) : IsClopen (row j ⁻¹' N) := by
    by_cases hj : j ∈ range (decode a)
    · obtain ⟨n, rfl⟩ := hj
      have he : row (decode a n) ⁻¹' N = V n := by
        ext p
        simp [N, a.property.eq_iff]
      rw [he]
      exact hv n
    · have he : row j ⁻¹' N = ∅ := by
        ext p
        simp [N, show ∀ n, decode a n ≠ j from fun n h ↦ hj ⟨n, h⟩]
      rw [he]
      exact isClopen_empty
  refine ⟨N, ⟨isOpen_compl_iff.mp ((open_iff _).mpr
    ⟨fun j ↦ (trace j).isClosed.isOpen_compl, ?_⟩),
    (open_iff _).mpr ⟨fun j ↦ (trace j).isOpen, ?_⟩⟩, Or.inl rfl, ?_⟩
  · intro b hb
    obtain ⟨i, hi⟩ : ∃ i, b.val i ≠ a.val i :=
      not_forall.mp fun h ↦ hb (Or.inl (congrArg anchor (Subtype.ext (funext h))))
    let S := decode a '' Iic i
    have hf : S.Finite := (finite_Iic _).image _
    filter_upwards [(hf.preimage b.property.injOn).eventually_cofinite_notMem] with m hm
    rintro (h | h)
    · cases h
    obtain ⟨n, q, hq, he⟩ := mem_iUnion.mp h
    obtain ⟨hj, rfl⟩ := row.inj he
    exact hm ⟨n, le_of_not_gt (fun hn ↦ hi (hbits n _ hq i hn)), hj⟩
  · rintro b (h | h)
    · obtain rfl : b = a := anchor.inj h
      exact (ht b ha).mono fun n hn ↦ Or.inr (mem_iUnion.mpr ⟨n, _, hmem n hn, rfl⟩)
    · obtain ⟨n, q, -, hq⟩ := mem_iUnion.mp h
      cases hq
  · rintro x (hx | hx)
    · exact (singleton_subset_iff.mpr ha) hx
    · obtain ⟨n, p, hp, rfl⟩ := mem_iUnion.mp hx
      exact hsub n hp

/-- Regularity follows by shrinking independently on the rows of one anchor. -/
public instance : RegularSpace X := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x S hs
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
  cases x with
  | row j p =>
    obtain ⟨V, hv, hsub, hp, -⟩ := patch p 0 ((open_iff U).mp ho |>.1 j)
    have h := row_clopen j hv
    exact ⟨_, h.isOpen.mem_nhds ⟨p, hp hx, rfl⟩, h.isClosed,
      (image_subset_iff.mpr hsub).trans hu⟩
  | anchor a =>
    obtain ⟨N, hn, ha, hsub⟩ := anchor_patch a ho hx
    exact ⟨_, hn.isOpen.mem_nhds ha, hn.isClosed, hsub.trans hu⟩

end TopologyByExample.OpenProblems.Resolved.CantorRows
