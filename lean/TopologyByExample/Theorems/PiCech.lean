/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HemicompactKOmega
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Compact subspace tests and separation by cozero sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a perfectly normal F-space the closure of every open set is open. -/
theorem extremal_of_perfect_f [PerfectlyNormalSpace X] [FSpace X] :
    ExtremallyDisconnected X := by
  have aux (U : Set X) (hu : IsOpen U) : ∃ f : C(X, ℝ), {x | f x ≠ 0} = U := by
    obtain ⟨f, hf, he⟩ := isZeroSet_of_closed_perfectlyNormal hu.isClosed_compl
    exact ⟨⟨f, hf⟩, show (f ⁻¹' {0})ᶜ = U by rw [he, compl_compl]⟩
  constructor
  intro U hu
  obtain ⟨f, hf⟩ := aux U hu
  obtain ⟨g, hg⟩ := aux (closure U)ᶜ isClosed_closure.isOpen_compl
  have hd := FSpace.out f g
  rw [hf, hg] at hd
  apply isClosed_compl_iff.mp
  apply closure_subset_iff_isClosed.mp
  exact fun _ hx hy ↦ disjoint_left.mp
    (hd (disjoint_compl_right.mono_left subset_closure)) hy hx

/-- A countable outer base shrinks around a compactum, trapping any sequence
chosen along it in a larger compactum. -/
theorem CechCompleteSpace.coherent [h : CechCompleteSpace X] : CompactlyCoherentSpace X := by
  have := h.t35
  apply CompactlyCoherentSpace.of_isClosed
  intro A ha
  have test (K : Set X) (hk : IsCompact K) : IsClosed (K ∩ A) := by
    have hsub : IsClosedEmbedding (Subtype.val : K → X) := .subtypeVal hk.isClosed
    have ht := hsub.isClosedMap _ (ha K hk)
    rwa [image_preimage_eq_inter_range, Subtype.range_val, inter_comm] at ht
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  have he : IsDenseEmbedding (stoneCechUnit : X → StoneCech X) := isDenseEmbedding_stoneCechUnit
  obtain ⟨C, W, hc, hxc, ho, hw, hs, hb⟩ :=
    SatA.exists_outer_base_of_isGδ he.isEmbedding (CechCompleteSpace.isGδ_range he) x
  obtain ⟨D, hd, hd', hd''⟩ := exists_mem_nhds_isClosed_subset
    ((test C hc).isOpen_compl.mem_nhds (show x ∉ C ∩ A from fun h ↦ hx h.2))
  by_contra hn
  have hex (n : ℕ) : ∃ y ∈ W n, y ∈ D ∧ y ∈ A := by
    by_contra! h
    exact hn (mem_of_superset (inter_mem ((ho n).mem_nhds (hs n hxc)) hd)
      fun _ h' ↦ h _ h'.1 h'.2)
  choose y hy hy' using hex
  have hK : IsCompact (C ∪ range y) := by
    classical
    refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
    obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hU (subset_union_left.trans hcov)
    obtain ⟨m, hm⟩ := hb _ (isOpen_biUnion fun i _ ↦ hU i) ht
    have hF : IsCompact (y '' Iio m) := ((finite_Iio m).image y).isCompact
    obtain ⟨t', ht'⟩ := hF.elim_finite_subcover U hU
      ((image_subset_range _ _).trans (subset_union_right.trans hcov))
    refine ⟨t ∪ t', ?_⟩
    rw [Finset.set_biUnion_union]
    rintro z (hz | ⟨n, rfl⟩)
    · exact Or.inl (ht hz)
    rcases lt_or_ge n m with hnm | hnm
    · exact Or.inr (ht' (mem_image_of_mem y hnm))
    exact Or.inl (hm (hw hnm (hy n)))
  obtain ⟨n, hn⟩ := hb _ ((test _ hK).inter hd').isOpen_compl
    fun _ hc h ↦ hd'' h.2 ⟨hc, h.1.2⟩
  exact hn (hy n) ⟨⟨.inr (mem_range_self n), (hy' n).2⟩, (hy' n).1⟩

namespace CechCompleteSpace

open CoverGames

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y] [CompactSpace Y]

private abbrev Node (e : X → Y) := {U : Set Y // IsOpen U ∧ (e ⁻¹' U).Nonempty}

private theorem split {e : X → Y} (he : IsEmbedding e) (hp : ¬HasIsolatedPoint X)
    (G : Set Y) (hg : IsOpen G) (hs : range e ⊆ G) (U : Node e) :
    ∃ L R : Node e, closure L.val ⊆ U.val ∩ G ∧ closure R.val ⊆ U.val ∩ G ∧
      Disjoint (closure L.val) (closure R.val) := by
  obtain ⟨x, hx⟩ := U.property.2
  have ht : (e ⁻¹' U.val).Nontrivial := (nontrivial_iff_ne_singleton hx).mpr
    fun h ↦ hp ⟨x, h ▸ U.property.1.preimage he.continuous⟩
  obtain ⟨a, ha, b, hb, hn⟩ := ht
  obtain ⟨V, W, hv, hw, hav, hbw, hd⟩ := t2_separation (he.injective.ne hn)
  have shrink (z : X) (hz : z ∈ e ⁻¹' U.val) (S : Set Y) (ho : IsOpen S) (h : e z ∈ S) :
      ∃ D : Node e, closure D.val ⊆ (U.val ∩ G) ∩ S := by
    obtain ⟨D, hd, hc, hs'⟩ := exists_mem_nhds_isClosed_subset
      (((U.property.1.inter hg).inter ho).mem_nhds ⟨⟨hz, hs (mem_range_self z)⟩, h⟩)
    exact ⟨⟨interior D, isOpen_interior, z, mem_interior_iff_mem_nhds.mpr hd⟩,
      (closure_minimal interior_subset hc).trans hs'⟩
  obtain ⟨L, hl⟩ := shrink a ha V hv hav
  obtain ⟨R, hr⟩ := shrink b hb W hw hbw
  exact ⟨L, R, hl.trans inter_subset_left, hr.trans inter_subset_left,
    hd.mono (hl.trans inter_subset_right) (hr.trans inter_subset_right)⟩

private theorem no_cover [Nonempty X] {e : X → Y} (he : IsEmbedding e) (hg : IsGδ (range e))
    (hp : ¬HasIsolatedPoint X) (h : Wins .point .one .sequence X) : False := by
  obtain ⟨G, ho, heq⟩ := hg.eq_iInter_nat
  choose L R hl hr hd using fun n ↦ split he hp (G n) (ho n)
    (show range e ⊆ G n by rw [heq]; exact iInter_subset _ n)
  let root : Node e := ⟨univ, isOpen_univ, Classical.arbitrary X, mem_univ _⟩
  let T : ℕ → Set (Node e) := Nat.rec {root} fun n F ↦ (L n '' F) ∪ (R n '' F)
  have ht (n : ℕ) : (T n).Finite := by
    induction n with
    | zero => exact finite_singleton _
    | succ n ih => exact (ih.image (L n)).union (ih.image (R n))
  let U (n : ℕ) : Set (Set X) := {V | IsOpen V ∧ ∀ P ∈ T n, ∃ Q ∈ T (n + 1),
    closure Q.val ⊆ P.val ∩ G n ∧ Disjoint V (e ⁻¹' closure Q.val)}
  have legal (n) : Legal .point (U n) := by
    have cover (x : X) : ∃ V ∈ U n, x ∈ V := by
      have step (P : Node e) : ∃ Q : Node e, (P ∈ T n → Q ∈ T (n + 1)) ∧
          closure Q.val ⊆ P.val ∩ G n ∧ e x ∉ closure Q.val := by
        by_cases hx : e x ∈ closure (L n P).val
        · exact ⟨R n P, fun h ↦ .inr (mem_image_of_mem _ h), hr n P,
            fun hy ↦ disjoint_left.mp (hd n P) hx hy⟩
        exact ⟨L n P, fun h ↦ .inl (mem_image_of_mem _ h), hl n P, hx⟩
      choose Q hq hs hx using step
      refine ⟨⋂ P ∈ T n, (e ⁻¹' closure (Q P).val)ᶜ,
        ⟨(ht n).isOpen_biInter (fun _ _ ↦
          (isClosed_closure.preimage he.continuous).isOpen_compl), fun P hP ↦
          ⟨Q P, hq P hP, hs P, disjoint_left.mpr fun _ hv hy ↦ mem_iInter₂.mp hv P hP hy⟩⟩,
        mem_iInter₂.mpr fun P _ ↦ hx P⟩
    obtain ⟨V, hv, -⟩ := cover (Classical.arbitrary X)
    refine ⟨⟨V, hv⟩, fun _ h ↦ h.1, fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨V, hv, hx⟩ := cover x
    exact ⟨V, hv, singleton_subset_iff.mpr hx⟩
  obtain ⟨F, -, hw⟩ := h.out
  obtain ⟨hf, hc⟩ := hw U legal
  choose V hv using fun n ↦ show ∃ v, F U n = {v} from (hf n).2
  have step (n : ℕ) (P : T n) : ∃ Q : T (n + 1), closure Q.val.val ⊆ P.val.val ∩ G n ∧
      Disjoint (V n) (e ⁻¹' closure Q.val.val) := by
    have hm : V n ∈ U n := (hf n).1 (by rw [hv]; exact mem_singleton _)
    obtain ⟨Q, hq, hs, hd⟩ := hm.2 P.val P.property
    exact ⟨⟨Q, hq⟩, hs, hd⟩
  choose next hs hd using step
  let B : (n : ℕ) → T n := Nat.rec ⟨root, mem_singleton _⟩ next
  let K (n : ℕ) := closure (B n).val.val
  have hsub (n : ℕ) : K (n + 1) ⊆ K n :=
    (hs n (B n)).trans (inter_subset_left.trans subset_closure)
  have hne (n : ℕ) : (K n).Nonempty := by
    obtain ⟨x, hx⟩ := (B n).val.property.2
    exact ⟨e x, subset_closure hx⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K hsub hne
    isClosed_closure.isCompact (fun _ ↦ isClosed_closure)
  have hm : y ∈ range e := by
    rw [heq]
    exact mem_iInter.mpr fun n ↦ (hs n (B n) (mem_iInter.mp hy (n + 1))).2
  obtain ⟨x, rfl⟩ := hm
  obtain ⟨v, hv', hx⟩ := hc {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv'
  rw [hv] at hn
  obtain rfl := mem_singleton_iff.mp hn
  exact disjoint_left.mp (hd n (B n)) (hx (mem_singleton _)) (mem_iInter.mp hy (n + 1))

/-- A nonempty Čech-complete Rothberger space has an isolated point. -/
theorem isolated [h : CechCompleteSpace X] (hw : Wins .point .one .sequence X) (hne : ¬IsEmpty X) :
    HasIsolatedPoint X := by
  have := h.t35
  have := not_isEmpty_iff.mp hne
  have he : IsDenseEmbedding (stoneCechUnit : X → StoneCech X) := isDenseEmbedding_stoneCechUnit
  exact of_not_not fun hp ↦ no_cover he.isEmbedding (isGδ_range he) hp hw

end CechCompleteSpace

end TopologyByExample
