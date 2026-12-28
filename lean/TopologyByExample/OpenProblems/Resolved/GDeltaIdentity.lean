/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Metrizable.Basic
public import TopologyByExample.OpenProblems.Definitions
import Mathlib.Topology.Metrizable.Uniformity
import TopologyByExample.Spaces.OmegaOne

/-!
# Countably compact groups in which the identity is a countable intersection of neighbourhoods

A countably compact Hausdorff group whose identity is the only common point of countably many of
its neighbourhoods is first countable, and so metrizable by the theorem of Birkhoff and Kakutani.
We give two ways to find such neighbourhoods.

* If the closure of a set has a countable network, countably many neighbourhoods of a point
  separate it from the other points of the closure.
* In a hereditarily normal group with a sequence converging to a different point, Katětov's
  argument on the product of a convergent sequence with a space gives countably many
  neighbourhoods of the identity with no other common point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.GDeltaIdentity

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- In a countably compact regular space a point which is the only common point of countably many
of its neighbourhoods has a countable neighbourhood base. -/
public theorem isCountablyGenerated_nhds {X : Type*} [TopologicalSpace X] [RegularSpace X]
    [CountablyCompactSpace X] {p : X} (W : ℕ → Set X) (hW : ∀ n, W n ∈ 𝓝 p)
    (h : ∀ x, (∀ n, x ∈ W n) → x = p) : (𝓝 p).IsCountablyGenerated := by
  have step (V : Set X) (hV : V ∈ 𝓝 p) : ∃ U ∈ 𝓝 p, closure U ⊆ V := by
    obtain ⟨U, hU, hc, hs⟩ := exists_mem_nhds_isClosed_subset hV
    exact ⟨U, hU, by rwa [hc.closure_eq]⟩
  choose! f hf hs using step
  let O : ℕ → Set X := fun n ↦ Nat.rec (W 0) (fun n V ↦ f (V ∩ W (n + 1))) n
  have hO (n : ℕ) : O n ∈ 𝓝 p := by
    induction n with
    | zero => exact hW 0
    | succ n ih => exact hf _ (inter_mem ih (hW (n + 1)))
  have hsub (n : ℕ) : closure (O (n + 1)) ⊆ O n ∩ W (n + 1) :=
    hs _ (inter_mem (hO n) (hW (n + 1)))
  have hanti : Antitone O := antitone_nat_of_succ_le fun n ↦
    subset_closure.trans ((hsub n).trans inter_subset_left)
  refine HasCountableBasis.isCountablyGenerated (p := fun _ ↦ True) (s := O)
    ⟨⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hn⟩ ↦ mem_of_superset (hO n) hn⟩⟩, to_countable _⟩
  by_contra! hne
  have (n : ℕ) : ∃ x ∈ O n, x ∉ U := not_subset.mp (hne n trivial)
  choose x hx hxU using this
  obtain ⟨a, -, ha⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt x
    (.of_forall fun _ ↦ mem_univ _)
  have hcl (n : ℕ) : a ∈ closure (O n) := by
    have hle : map x atTop ≤ 𝓟 (O n) := le_principal_iff.2 <| mem_map.2 <|
      mem_of_superset (Ici_mem_atTop n) fun m hm ↦ hanti hm (hx m)
    exact mem_closure_iff_clusterPt.2 (ClusterPt.mono ha hle)
  have hap : a = p := by
    refine h a fun n ↦ ?_
    cases n with
    | zero => exact (hsub 0 (hcl 1)).1
    | succ n => exact (hsub n (hcl (n + 1))).2
  subst hap
  obtain ⟨n, hn⟩ := (ha.frequently hU).exists
  exact hxU n hn

/-- A countably compact Hausdorff group whose identity is the only common point of countably many
of its neighbourhoods is metrizable. -/
public theorem metrizableSpace [IsTopologicalGroup G] [T2Space G] [CountablyCompactSpace G]
    (W : ℕ → Set G) (hW : ∀ n, W n ∈ 𝓝 1) (h : ∀ x, (∀ n, x ∈ W n) → x = 1) :
    MetrizableSpace G := by
  have h1 := isCountablyGenerated_nhds W hW h
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have : (uniformity G).IsCountablyGenerated := by
    change (Filter.comap (fun p : G × G ↦ p.2 * p.1⁻¹) (𝓝 (1 : G))).IsCountablyGenerated
    infer_instance
  exact UniformSpace.metrizableSpace

/-- If the closure of a set has a countable network, then countably many neighbourhoods of a point
have no common point in the closure apart from the point itself. -/
public theorem exists_nhds_of_network {X : Type*} [TopologicalSpace X] [T3Space X] {A : Set X}
    {N : Set (Set (closure A))} (hN : N.Countable) (hn : IsNetwork N) (p : X) :
    ∃ W : ℕ → Set X, (∀ n, W n ∈ 𝓝 p) ∧ ∀ x ∈ closure A, (∀ n, x ∈ W n) → x = p := by
  let M : Set (Set X) := insert univ
    ((fun B : Set (closure A) ↦ (closure (Subtype.val '' B))ᶜ) '' N) ∩ {V | V ∈ 𝓝 p}
  have hM : M.Countable := ((hN.image _).insert _).mono inter_subset_left
  have hne : M.Nonempty := ⟨univ, mem_insert _ _, univ_mem⟩
  obtain ⟨W, hW⟩ := hM.exists_eq_range hne
  refine ⟨W, fun n ↦ (hW ▸ mem_range_self n : W n ∈ M).2, fun x hx h ↦ ?_⟩
  by_contra hxp
  obtain ⟨U, hU, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    (isOpen_compl_singleton.mem_nhds (show x ∈ ({p} : Set X)ᶜ from hxp))
  obtain ⟨B, hB, hxB, hBU⟩ := hn (Subtype.val ⁻¹' interior U)
    (isOpen_interior.preimage continuous_subtypeVal) ⟨x, hx⟩ (mem_interior_iff_mem_nhds.mpr hU)
  have hcl : closure (Subtype.val '' B) ⊆ U := closure_minimal
    (image_subset_iff.mpr (hBU.trans (preimage_mono interior_subset))) hc
  have hmem : (closure (Subtype.val '' B))ᶜ ∈ M :=
    ⟨mem_insert_of_mem _ (mem_image_of_mem _ hB),
      isClosed_closure.isOpen_compl.mem_nhds fun hp ↦ hs (hcl hp) rfl⟩
  rw [hW] at hmem
  obtain ⟨n, hn⟩ := hmem
  exact (hn ▸ h n : x ∈ (closure (Subtype.val '' B))ᶜ) (subset_closure ⟨_, hxB, rfl⟩)

/-- In a monolithic space the closure of a countable set has a countable network. -/
public theorem countable_network {X : Type*} [TopologicalSpace X] (h : IsMonolithicSpace X)
    {A : Set X} (hA : A.Countable) :
    ∃ N : Set (Set (closure A)), N.Countable ∧ IsNetwork N := by
  obtain ⟨N, hN, hc⟩ := h A
  refine ⟨N, ?_, hN⟩
  rw [← Cardinal.le_aleph0_iff_set_countable]
  exact hc.trans (max_le le_rfl (Cardinal.le_aleph0_iff_set_countable.mpr hA))

/-- **Katětov's argument in a group.** In a hereditarily normal group with a sequence converging
to a point different from its terms, the identity is the only common point of countably many
neighbourhoods. -/
public theorem exists_nhds_of_tendsto [IsTopologicalGroup G] [T5Space G] {s : ℕ → G} {a : G}
    (ha : ∀ n, s n ≠ a) (ht : Tendsto s atTop (𝓝 a)) :
    ∃ W : ℕ → Set G, (∀ n, W n ∈ 𝓝 1) ∧ ∀ x, (∀ n, x ∈ W n) → x = 1 := by
  -- closed neighbourhoods of the identity avoiding the quotients of the sequence
  have hq (n : ℕ) : ∃ C ∈ 𝓝 (1 : G), IsClosed C ∧ a⁻¹ * s n ∉ C := by
    have h1 : a⁻¹ * s n ≠ 1 := fun h ↦ ha n (inv_mul_eq_one.mp h).symm
    obtain ⟨C, hC, hc, hs⟩ := exists_mem_nhds_isClosed_subset
      (isOpen_compl_singleton.mem_nhds (show (1 : G) ∈ ({a⁻¹ * s n} : Set G)ᶜ from h1.symm))
    exact ⟨C, hC, hc, fun h ↦ hs h rfl⟩
  choose C hC hc hs using hq
  let N : Set G := ⋂ n, C n
  have hN : IsClosed N := isClosed_iInter hc
  let A : Set G := (fun y ↦ a * y) '' (N \ {1})
  have hAN : closure A ⊆ (fun y ↦ a * y) '' N :=
    closure_minimal (image_mono sdiff_subset) ((Homeomorph.mulLeft a).isClosedMap _ hN)
  have hSC : IsClosed (insert a (range s)) := ht.isCompact_insert_range.isClosed
  have h1 : Disjoint (closure A) (range s) := by
    rw [disjoint_left]
    rintro _ hx ⟨n, rfl⟩
    obtain ⟨y, hy, he⟩ := hAN hx
    refine hs n (mem_iInter.mp ?_ n)
    rwa [← he, inv_mul_cancel_left]
  have h2 : Disjoint A (closure (range s)) := by
    rw [disjoint_right]
    rintro x hx ⟨y, ⟨hy, hy1⟩, rfl⟩
    rcases closure_minimal (subset_insert _ _) hSC hx with he | ⟨n, he⟩
    · exact hy1 (mul_eq_left.mp he)
    · refine hs n (mem_iInter.mp ?_ n)
      rwa [he, inv_mul_cancel_left]
  obtain ⟨U, V, hU, hV, hAU, hsV, hd⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal h1 h2)
  refine ⟨fun n ↦ C n ∩ (fun y ↦ s n * y) ⁻¹' V, fun n ↦ inter_mem (hC n) ?_, fun x hx ↦ ?_⟩
  · exact (hV.preimage (continuous_const_mul (s n))).mem_nhds
      (by simpa using hsV (mem_range_self n))
  · by_contra hx1
    have hxA : a * x ∈ U := hAU ⟨x, ⟨mem_iInter.mpr fun n ↦ (hx n).1, hx1⟩, rfl⟩
    have htx : Tendsto (fun n ↦ s n * x) atTop (𝓝 (a * x)) := ht.mul_const x
    obtain ⟨n, hn⟩ := (htx.eventually (hU.mem_nhds hxA)).exists
    exact disjoint_left.mp hd hn (hx n).2

/-- The version of `exists_nhds_of_tendsto` for a sequence without repetitions. -/
public theorem exists_nhds_of_injective [IsTopologicalGroup G] [T5Space G] {s : ℕ → G} {a : G}
    (hs : Function.Injective s) (ht : Tendsto s atTop (𝓝 a)) :
    ∃ W : ℕ → Set G, (∀ n, W n ∈ 𝓝 1) ∧ ∀ x, (∀ n, x ∈ W n) → x = 1 := by
  have hev : ∀ᶠ n in atTop, s n ≠ a := by
    rw [← Nat.cofinite_eq_atTop]
    exact hs.tendsto_cofinite.eventually (eventually_cofinite_ne a)
  obtain ⟨m, hm⟩ := eventually_atTop.mp hev
  exact exists_nhds_of_tendsto (s := fun n ↦ s (n + m)) (fun n ↦ hm _ (Nat.le_add_left _ _))
    (ht.comp (tendsto_add_atTop_nat m))

end TopologyByExample.OpenProblems.Resolved.GDeltaIdentity
