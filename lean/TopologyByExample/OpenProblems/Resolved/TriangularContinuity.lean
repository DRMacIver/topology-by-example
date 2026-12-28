/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.FilterTraces
import Mathlib.Tactic.Choose

/-!
# A triangle obstruction to discontinuity

A failure of strong quasicontinuity produces two sequences. The entries
f(aᵢ,bⱼ) above the diagonal stay close to the target, while all entries on
or below the diagonal lie outside a larger neighbourhood.

Choose a free ultrafilter along the rows aᵢ. The column labels bⱼ are bad
on an ultrafilter-large set. Thicken each column to an open set preserving
all its finitely many good entries and missing the closure of the trace
of a middle neighbourhood. At an accumulation point of the thickenings,
every row is good. The trace separation from `FilterTraces` rules this out.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TightContinuity

open SeparateContinuity

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- The entries above and below the diagonal have incompatible values. -/
def Triangle (f : X → Y → Z) (A B : Set Z) : Prop :=
  ∃ a : ℕ → X, ∃ b : ℕ → Y, (∀ i j, i < j → f (a i) (b j) ∈ A) ∧
    ∀ i j, j ≤ i → f (a i) (b j) ∈ B

private theorem build {f : X → Y → Z}
    (h₁ : ∀ y, Continuous (fun x ↦ f x y)) (h₂ : ∀ x, Continuous (f x))
    {A B : Set Z} (ha : IsOpen A) (hb : IsOpen B)
    {U : Set X} (hu : IsOpen U) (hne : U.Nonempty) {y : Y} (hy : ∀ x ∈ U, f x y ∈ A)
    (h : ∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ U →
      ∀ W : Set Y, IsOpen W → y ∈ W → ∃ a ∈ V, ∃ b ∈ W, f a b ∈ B) :
    Triangle f A B := by
  let S := {p : Set X × Set Y // IsOpen p.1 ∧ p.1.Nonempty ∧ p.1 ⊆ U ∧
    IsOpen p.2 ∧ y ∈ p.2}
  choose a ha' b hb' hB using fun s : S ↦ h s.val.1 s.property.1 s.property.2.1
    s.property.2.2.1 s.val.2 s.property.2.2.2.1 s.property.2.2.2.2
  let step (s : S) : S :=
    ⟨(s.val.1 ∩ (fun x ↦ f x (b s)) ⁻¹' B, s.val.2 ∩ (f (a s)) ⁻¹' A),
      s.property.1.inter (hb.preimage (h₁ _)), ⟨a s, ha' s, hB s⟩,
      inter_subset_left.trans s.property.2.2.1, s.property.2.2.2.1.inter (ha.preimage (h₂ _)),
      s.property.2.2.2.2, hy _ (s.property.2.2.1 (ha' s))⟩
  let p : ℕ → S := Nat.rec ⟨(U, univ), hu, hne, Subset.rfl, isOpen_univ, mem_univ _⟩
    (fun _ s ↦ step s)
  have hm : Antitone (fun n ↦ (p n).val.1) :=
    antitone_nat_of_succ_le fun _ ↦ inter_subset_left
  have hn : Antitone (fun n ↦ (p n).val.2) :=
    antitone_nat_of_succ_le fun _ ↦ inter_subset_left
  refine ⟨fun i ↦ a (p i), fun j ↦ b (p j), fun i j hij ↦ ?_, fun i j hji ↦ ?_⟩
  · have hh : b (p j) ∈ (p (i+1)).val.2 := hn hij (hb' (p j))
    exact hh.2
  · have hh : a (p i) ∈ (p (j+1)).val.1 :=
      hm (Nat.succ_le_succ hji) (show a (p i) ∈ (p (i+1)).val.1 from ⟨ha' _, hB _⟩)
    exact hh.2

omit [TopologicalSpace X] in
/-- Two separated traces rule out the triangular pattern. -/
theorem no_triangle (hy : HasOpenAccumulation Y) {f : X → Y → Z}
    (h₂ : ∀ x, Continuous (f x)) {A B : Set Z} (ha : IsOpen A)
    (hsep : ∀ p : Ultrafilter X, ∃ D : Set Y, trace f p B ⊆ (closure D)ᶜ ∧
      ∀ y ∈ trace f p (closure A), y ∉ closure Dᶜ) : ¬ Triangle f A B := by
  rintro ⟨a, b, hA, hB⟩
  let p := (Ultrafilter.of (atTop : Filter ℕ)).map a
  obtain ⟨D, hd, he⟩ := hsep p
  let W (n : ℕ) := (closure D)ᶜ ∩ ⋂ i ∈ Finset.range n, (f (a i)) ⁻¹' A
  have ho (n) : IsOpen (W n) := isClosed_closure.isOpen_compl.inter
    (isOpen_biInter_finset fun i _ ↦ ha.preimage (h₂ (a i)))
  have hb (n) : b n ∈ W n := by
    refine ⟨hd ?_, mem_iInter₂.mpr fun i hi ↦ hA i n (Finset.mem_range.mp hi)⟩
    apply Ultrafilter.mem_map.mpr
    exact Ultrafilter.of_le atTop (mem_of_superset (Ici_mem_atTop n) fun i hi ↦ hB i n hi)
  obtain ⟨q, hq⟩ := hy W ho fun n ↦ ⟨b n, hb n⟩
  have hgood (i) : f (a i) q ∈ closure A := by
    have h : q ∈ closure ((f (a i)) ⁻¹' A) :=
      hq.mem_closure (m := i+1) fun _ hn _ hx ↦
        mem_iInter₂.mp hx.2 i (Finset.mem_range.mpr hn)
    exact map_mem_closure (h₂ (a i)) h (fun _ hx ↦ hx)
  refine he q ?_ (hq.mem_closure (m := 0) fun _ _ _ hx hd ↦ hx.1 (subset_closure hd))
  change {x | f x q ∈ closure A} ∈ (Ultrafilter.of (atTop : Filter ℕ)).map a
  rw [Ultrafilter.mem_map]
  exact univ_mem' hgood

private theorem gap {F H : Set Z} (hf : IsClosed F) (hh : F ⊆ interior H) :
    Disjoint (closure (interior F)) (closure Hᶜ) := by
  rw [closure_compl]
  exact disjoint_compl_right.mono_left ((closure_minimal interior_subset hf).trans hh)

/-- Repeated regular shrinkings suffice for the trace comparison. -/
theorem strong [CountablyTightSpace Y] [RegularSpace Z] (hx : HasOpenAccumulation X)
    (hy : HasOpenAccumulation Y) {f : X → Y → Z}
    (h₁ : ∀ y, Continuous (fun x ↦ f x y)) (h₂ : ∀ x, Continuous (f x)) (x : X) (y : Y) :
    StronglyQuasicontinuousAt f x y := by
  intro U hu O ho
  by_contra! h
  obtain ⟨E, he, hE, heo⟩ := exists_mem_nhds_isClosed_subset ho
  obtain ⟨D, hd, hD, hde⟩ := exists_mem_nhds_isClosed_subset (interior_mem_nhds.mpr he)
  obtain ⟨C, hc, hC, hcd⟩ := exists_mem_nhds_isClosed_subset (interior_mem_nhds.mpr hd)
  obtain ⟨B, hb, hB, hbc⟩ := exists_mem_nhds_isClosed_subset (interior_mem_nhds.mpr hc)
  obtain ⟨A, ha, hA, hab⟩ := exists_mem_nhds_isClosed_subset (interior_mem_nhds.mpr hb)
  let W := interior U ∩ (fun a ↦ f a y) ⁻¹' interior A
  have hw : IsOpen W := isOpen_interior.inter (isOpen_interior.preimage (h₁ y))
  have hne : W.Nonempty :=
    ⟨x, mem_interior_iff_mem_nhds.mpr hu, mem_interior_iff_mem_nhds.mpr ha⟩
  have ht : Triangle f (interior A) Eᶜ := by
    refine build h₁ h₂ isOpen_interior hE.isOpen_compl hw hne (fun _ hx ↦ hx.2)
      (fun V hv hn hs T ht hy' ↦ ?_)
    obtain ⟨a, ha', b, hb', hf⟩ := h V hv hn (hs.trans (inter_subset_left.trans interior_subset))
      T (ht.mem_nhds hy')
    exact ⟨a, ha', b, hb', fun h' ↦ hf (heo h')⟩
  refine no_triangle hy h₂ isOpen_interior (fun p ↦ ?_) ht
  refine ⟨trace f p (interior D), fun _ hh ↦
    separate hx h₁ h₂ isOpen_interior hE.isOpen_compl (gap hD hde) hh, fun q hq hq' ↦ ?_⟩
  have hqB : q ∈ trace f p (interior B) :=
    mem_of_superset (show {a | f a q ∈ closure (interior A)} ∈ p.toFilter from hq)
      (fun _ h' ↦ hab (closure_minimal interior_subset hA h'))
  apply separate hx h₁ h₂ hC.isOpen_compl isOpen_interior (gap hB hbc).symm hqB
  refine closure_mono (s := (trace f p (interior D))ᶜ) ?_ hq'
  intro z hz
  exact mem_of_superset (show {a | f a z ∈ (interior D)ᶜ} ∈ p.toFilter from trace_compl hz)
    (fun _ h' h'' ↦ h' (hcd h''))

end TopologyByExample.OpenProblems.Resolved.TightContinuity
