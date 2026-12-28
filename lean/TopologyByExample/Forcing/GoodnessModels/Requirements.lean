/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Zorn
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Constructions

/-!
# Ultrafilters which meet given sets of finite sets

A *requirement* is a set `S` of finite sets of natural numbers. A set `A` of natural numbers meets
`S` if for each `k` some member of `S` is a subset of `A` without elements below `k`. Let `B` be a
set of sets of natural numbers. A set `R` of requirements is consistent for `B` if in each finite
cover of a finite intersection of members of `B` one of the sets meets any finitely many given
members of `R`. This holds if and only if some ultrafilter contains `B` and all its members meet
all members of `R`.

A *proposal* assigns to each index `H` a set of pairs `(s, Y)`, where `s` is a finite set of natural
numbers and `Y` is a finite set of points outside the set `w H`. Some points are *hit*. A proposal
gives the requirements of the first coordinates for each `H`, and the requirement of the first
coordinates of the pairs, for any `H`, all points of which are hit. We show that consistent
requirements can be extended such that for each ultrafilter which satisfies them, and for each
proposal whose requirements for all `H` are satisfied, the requirement for the hit points is
satisfied as well. The hypothesis is that certain sets of finite sets of points have a member all
points of which are hit, if they have for each `H` a member outside `w H`.

* `Consistent`, `consistent_iff_exists_ultrafilter`: consistent requirements;
* `Proposal.Bundle`: the sets of points used in the hypothesis;
* `Proposal.consistent_hits`: the requirements for the hit points can be added;
* `Proposal.exists_maximal`: a maximal set of proposals, which does not depend on the hit points;
* `Proposal.exists_step`: one step of the construction of the ultrafilter, for several possible sets
  of hit points at the same time.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.GoodnessModels

/-- The set `A` has subsets in `S` without small elements. -/
def Meets (S : Set (Finset ℕ)) (A : Set ℕ) : Prop :=
  ∀ k, ∃ s ∈ S, ∀ n ∈ s, n ∈ A ∧ k ≤ n

theorem Meets.mono {S : Set (Finset ℕ)} {A A' : Set ℕ} (h : Meets S A) (hA : A ⊆ A') :
    Meets S A' := fun k ↦
  let ⟨s, hs, h1⟩ := h k
  ⟨s, hs, fun n hn ↦ ⟨hA (h1 n hn).1, (h1 n hn).2⟩⟩

/-- In each finite cover of a finite intersection of members of `B`, some set meets any finitely
many given members of `R`. -/
def Consistent (B : Set (Set ℕ)) (R : Set (Set (Finset ℕ))) : Prop :=
  ∀ b ⊆ B, b.Finite → ∀ r ⊆ R, r.Finite → ∀ T : Set (Set ℕ), T.Finite → ⋂₀ b ⊆ ⋃₀ T →
    ∃ t ∈ T, ∀ S ∈ r, Meets S t

theorem Consistent.mono {B : Set (Set ℕ)} {R R' : Set (Set (Finset ℕ))} (h : Consistent B R)
    (hR : R' ⊆ R) : Consistent B R' := fun b hb hb' r hr ↦ h b hb hb' r (hr.trans hR)

/-- Consistent sets of requirements are given by ultrafilters. -/
theorem consistent_iff_exists_ultrafilter {B : Set (Set ℕ)} {R : Set (Set (Finset ℕ))} :
    Consistent B R ↔
      ∃ D : Ultrafilter ℕ, (∀ A ∈ B, A ∈ D) ∧ ∀ S ∈ R, ∀ A ∈ D, Meets S A := by
  constructor
  · intro h
    let Small (A : Set ℕ) : Prop := ∃ b ⊆ B, b.Finite ∧ ∃ r ⊆ R, r.Finite ∧
      ∃ T : Set (Set ℕ), T.Finite ∧ A ∩ ⋂₀ b ⊆ ⋃₀ T ∧ ∀ t ∈ T, ∃ S ∈ r, ¬Meets S t
    have hmono {A A' : Set ℕ} (hA : A ⊆ A') : Small A' → Small A :=
      fun ⟨b, h1, h2, r, h3, h4, T, h5, h6, h7⟩ ↦
        ⟨b, h1, h2, r, h3, h4, T, h5, (inter_subset_inter_left _ hA).trans h6, h7⟩
    let F : Filter ℕ :=
      { sets := {A | Small Aᶜ}
        univ_sets := ⟨∅, empty_subset _, finite_empty, ∅, empty_subset _, finite_empty, ∅,
          finite_empty, by simp, by simp⟩
        sets_of_superset := fun hA hAA' ↦ hmono (compl_subset_compl.mpr hAA') hA
        inter_sets := by
          rintro A A' ⟨b, h1, h2, r, h3, h4, T, h5, h6, h7⟩
            ⟨b', h1', h2', r', h3', h4', T', h5', h6', h7'⟩
          refine ⟨b ∪ b', union_subset h1 h1', h2.union h2', r ∪ r', union_subset h3 h3',
            h4.union h4', T ∪ T', h5.union h5', ?_, ?_⟩
          · rintro n ⟨hn, hb⟩
            rw [sInter_union] at hb
            rw [sUnion_union]
            rw [compl_inter] at hn
            exact hn.imp (fun hn ↦ h6 ⟨hn, hb.1⟩) fun hn ↦ h6' ⟨hn, hb.2⟩
          · rintro t (ht | ht)
            · exact (h7 t ht).imp fun S hS ↦ ⟨Or.inl hS.1, hS.2⟩
            · exact (h7' t ht).imp fun S hS ↦ ⟨Or.inr hS.1, hS.2⟩ }
    have hF : F.NeBot := by
      refine neBot_iff.mpr fun hF ↦ ?_
      have h0 : (∅ : Set ℕ) ∈ F := hF ▸ mem_bot
      obtain ⟨b, h1, h2, r, h3, h4, T, h5, h6, h7⟩ := h0
      obtain ⟨t, ht, h8⟩ := h b h1 h2 r h3 h4 T h5 (by simpa using h6)
      obtain ⟨S, hS, h9⟩ := h7 t ht
      exact h9 (h8 S hS)
    refine ⟨Ultrafilter.of F, fun A hA ↦ Ultrafilter.of_le F ?_, fun S hS A hA ↦ ?_⟩
    · exact ⟨{A}, singleton_subset_iff.mpr hA, finite_singleton A, ∅, empty_subset _, finite_empty,
        ∅, finite_empty, by simp, by simp⟩
    · by_contra hn
      have h1 : Aᶜ ∈ F := ⟨∅, empty_subset _, finite_empty, {S}, singleton_subset_iff.mpr hS,
        finite_singleton S, {A}, finite_singleton A, by simp, by simpa using hn⟩
      exact Ultrafilter.compl_notMem_iff.mpr hA (Ultrafilter.of_le F h1)
  · rintro ⟨D, h1, h2⟩ b hb hbf r hr _ T hT hbT
    have h3 : ⋃₀ T ∈ D := mem_of_superset ((sInter_mem hbf).mpr fun A hA ↦ h1 A (hb hA)) hbT
    obtain ⟨t, ht, h4⟩ := (Ultrafilter.finite_sUnion_mem_iff hT).mp h3
    exact ⟨t, ht, fun S hS ↦ h2 S (hr hS) t h4⟩

/-- Consistency has finite character. -/
theorem consistent_sUnion {B : Set (Set ℕ)} {c : Set (Set (Set (Finset ℕ)))} (hne : c.Nonempty)
    (hc : DirectedOn (· ⊆ ·) c) (h : ∀ R ∈ c, Consistent B R) : Consistent B (⋃₀ c) := by
  intro b hb hbf r hr hrf
  obtain ⟨R, hR, h1⟩ := hc.exists_mem_subset_of_finite_of_subset_sUnion hne hrf hr
  exact h R hR b hb hbf r h1 hrf

/-! ### Proposals -/

/-- For each index `H` a set of pairs of a finite set of numbers and a finite set of points. -/
abbrev Proposal (ι P : Type*) := ι → Set (Finset ℕ × Finset P)

namespace Proposal

variable {ι P : Type*}

/-- The requirement given by the first coordinates for the index `H`. -/
def req (f : Proposal ι P) (H : ι) : Set (Finset ℕ) := Prod.fst '' f H

/-- The requirement given by all pairs the points of which are hit. -/
def hits (hit : Set P) (f : Proposal ι P) : Set (Finset ℕ) :=
  {s | ∃ H, ∃ Y : Finset P, (s, Y) ∈ f H ∧ ∀ y ∈ Y, y ∈ hit}

/-- The requirements of the members of `F`, for all indices. -/
def reqs (F : Set (Proposal ι P)) : Set (Set (Finset ℕ)) := {S | ∃ f ∈ F, ∃ H, S = req f H}

theorem reqs_mono {F F' : Set (Proposal ι P)} (h : F ⊆ F') : reqs F ⊆ reqs F' :=
  fun _ ⟨f, hf, H, hS⟩ ↦ ⟨f, h hf, H, hS⟩

/-- For the colouring `c` some colour has the following property: each member of `r` contains a
subset of `A` of this colour without elements below `k`, and for each `f ∈ J` the set `Z` contains a
pair in some `f H` whose first coordinate is such a set. -/
def Catches (A : Set ℕ) (r : Set (Set (Finset ℕ))) (J : Set (Proposal ι P)) (k : ℕ)
    (Z : Set (Finset ℕ × Finset P)) {m : ℕ} (c : ℕ → Fin m) : Prop :=
  ∃ i, (∀ S ∈ r, ∃ s ∈ S, ∀ n ∈ s, n ∈ A ∧ k ≤ n ∧ c n = i) ∧
    ∀ f ∈ J, ∃ p ∈ Z, (∃ H, p ∈ f H) ∧ ∀ n ∈ p.1, n ∈ A ∧ k ≤ n ∧ c n = i

/-- The finite sets of points which come from a finite set of pairs that catches every colouring
with `m` colours. -/
def Bundle (A : Set ℕ) (r : Set (Set (Finset ℕ))) (J : Set (Proposal ι P)) (k m : ℕ) :
    Set (Finset P) :=
  {Y | ∃ Z : Finset (Finset ℕ × Finset P), (∀ y, y ∈ Y ↔ ∃ p ∈ Z, y ∈ p.2) ∧
    ∀ c : ℕ → Fin m, Catches A r J k Z c}

/-- If the requirements are consistent, then for each index `H` finitely many pairs of the
proposals at `H` catch every colouring. -/
theorem exists_mem_bundle {B : Set (Set ℕ)} {b : Set (Set ℕ)} {r : Set (Set (Finset ℕ))}
    {J : Set (Proposal ι P)} {w : ι → Set P} (hw : ∀ f ∈ J, ∀ H, ∀ p ∈ f H, ∀ y ∈ p.2, y ∉ w H)
    (hJ : J.Finite) (hb : b ⊆ B) (hbf : b.Finite) (hr : r.Finite) (hcon : Consistent B (r ∪ reqs J))
    (k m : ℕ) (H : ι) : ∃ Y ∈ Bundle (⋂₀ b) r J k m, ∀ y ∈ Y, y ∉ w H := by
  classical
  suffices h : ∃ Z : Finset (Finset ℕ × Finset P), (∀ p ∈ Z, ∃ f ∈ J, p ∈ f H) ∧
      ∀ c ∈ (univ : Set (ℕ → Fin m)), Catches (⋂₀ b) r J k Z c by
    obtain ⟨Z, h1, h2⟩ := h
    refine ⟨Z.biUnion Prod.snd, ⟨Z, fun y ↦ Finset.mem_biUnion, fun c ↦ h2 c (mem_univ c)⟩,
      fun y hy ↦ ?_⟩
    obtain ⟨p, hp, hy⟩ := Finset.mem_biUnion.mp hy
    obtain ⟨f, hf, hpf⟩ := h1 p hp
    exact hw f hf H p hpf y hy
  have hmono {Z Z' : Finset (Finset ℕ × Finset P)} (hZ : Z ⊆ Z') {c : ℕ → Fin m} :
      Catches (⋂₀ b) r J k Z c → Catches (⋂₀ b) r J k Z' c := fun ⟨i, h1, h2⟩ ↦
    ⟨i, h1, fun f hf ↦ (h2 f hf).imp fun p hp ↦ ⟨hZ hp.1, hp.2⟩⟩
  refine isCompact_univ.induction_on ⟨∅, by simp, by simp⟩
    (fun s t hst ⟨Z, h1, h2⟩ ↦ ⟨Z, h1, fun c hc ↦ h2 c (hst hc)⟩) ?_ ?_
  · rintro s t ⟨Z, h1, h2⟩ ⟨Z', h1', h2'⟩
    refine ⟨Z ∪ Z', fun p hp ↦ (Finset.mem_union.mp hp).elim (h1 p) (h1' p), ?_⟩
    rintro c (hc | hc)
    exacts [hmono Finset.subset_union_left (h2 c hc), hmono Finset.subset_union_right (h2' c hc)]
  · intro c _
    let r' : Set (Set (Finset ℕ)) := r ∪ (fun f : Proposal ι P ↦ req f H) '' J
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hcon b hb hbf r' (union_subset_union_right _
      (image_subset_iff.mpr fun f hf ↦ ⟨f, hf, H, rfl⟩)) (hr.union (hJ.image _))
      (range fun i : Fin m ↦ c ⁻¹' {i} ∩ ⋂₀ b) (finite_range _)
      fun n hn ↦ ⟨_, ⟨c n, rfl⟩, rfl, hn⟩
    have h1 (S : r') : ∃ s ∈ S.val, ∀ n ∈ s, n ∈ c ⁻¹' {i} ∩ ⋂₀ b ∧ k ≤ n := hi S S.property k
    choose s hs hsn using h1
    have h2 (f : J) : ∃ p ∈ f.val H, p.1 = s ⟨req f.val H, Or.inr ⟨f, f.property, rfl⟩⟩ :=
      hs ⟨req f.val H, Or.inr ⟨f, f.property, rfl⟩⟩
    choose p hp hps using h2
    have : Finite r' := (hr.union (hJ.image _)).to_subtype
    have : Finite J := hJ.to_subtype
    let E : Set ℕ := ⋃ S : r', ↑(s S)
    have hE : E.Finite := finite_iUnion fun S ↦ (s S).finite_toSet
    refine ⟨{d | ∀ n ∈ E, d n = c n}, mem_nhdsWithin_of_mem_nhds ?_, (finite_range p).toFinset,
      fun q hq ↦ ?_, fun d hd ↦ ⟨i, fun S hS ↦ ?_, fun f hf ↦ ?_⟩⟩
    · have h3 : {d : ℕ → Fin m | ∀ n ∈ E, d n = c n} = ⋂ n ∈ E, {d | d n = c n} := by
        ext d
        simp
      rw [h3, biInter_mem hE]
      intro n _
      have h3 : Continuous fun d : ℕ → Fin m ↦ d n := continuous_apply n
      have h4 : IsOpen {d : ℕ → Fin m | d n = c n} :=
        (isOpen_discrete ({c n} : Set (Fin m))).preimage h3
      exact h4.mem_nhds rfl
    · obtain ⟨f, rfl⟩ := (finite_range p).mem_toFinset.mp hq
      exact ⟨f, f.property, hp f⟩
    · refine ⟨s ⟨S, Or.inl hS⟩, hs ⟨S, Or.inl hS⟩, fun n hn ↦ ?_⟩
      obtain ⟨⟨h4, h5⟩, h6⟩ := hsn _ n hn
      exact ⟨h5, h6, (hd n (mem_iUnion.mpr ⟨_, hn⟩)).trans h4⟩
    · refine ⟨p ⟨f, hf⟩, by simp, ⟨H, hp ⟨f, hf⟩⟩, fun n hn ↦ ?_⟩
      rw [hps ⟨f, hf⟩] at hn
      obtain ⟨⟨h4, h5⟩, h6⟩ := hsn _ n hn
      exact ⟨h5, h6, (hd n (mem_iUnion.mpr ⟨_, hn⟩)).trans h4⟩

/-- The set of proposals `F` is *good* for the requirements `R` and the hit points if each bundle
given by finitely many members of `F` and finitely many requirements has a member all points of
which are hit, provided that for each index `H` it has a member outside `w H`. -/
def Good (B : Set (Set ℕ)) (R : Set (Set (Finset ℕ))) (F : Set (Proposal ι P)) (w : ι → Set P)
    (hit : Set P) : Prop :=
  ∀ b ⊆ B, b.Finite → ∀ r ⊆ R ∪ reqs F, r.Finite → ∀ J ⊆ F, J.Finite → ∀ k m,
    (∀ H, ∃ Y ∈ Bundle (⋂₀ b) r J k m, ∀ y ∈ Y, y ∉ w H) →
      ∃ Y ∈ Bundle (⋂₀ b) r J k m, ∀ y ∈ Y, y ∈ hit

variable {B : Set (Set ℕ)} {R : Set (Set (Finset ℕ))} {F : Set (Proposal ι P)} {w : ι → Set P}
  {hit : Set P}

/-- The requirements for the hit points can be added to consistent requirements. -/
theorem consistent_hits (hw : ∀ f ∈ F, ∀ H, ∀ p ∈ f H, ∀ y ∈ p.2, y ∉ w H)
    (hgood : Good B R F w hit) (hcon : Consistent B (R ∪ reqs F)) :
    Consistent B (R ∪ reqs F ∪ hits hit '' F) := by
  classical
  intro b hb hbf r hr hrf T hT hbT
  by_contra! hn
  obtain ⟨J, hJF, hJ, hJr⟩ : ∃ J ⊆ F, J.Finite ∧ r ⊆ (r ∩ (R ∪ reqs F)) ∪ hits hit '' J := by
    have h1 : r ∩ hits hit '' F ⊆ hits hit '' F := inter_subset_right
    obtain ⟨J, hJF, hJ, h2⟩ := exists_subset_image_finite_and.mp
      ⟨_, h1, hrf.inter_of_left _, rfl⟩
    exact ⟨J, hJF, hJ, fun S hS ↦ (hr hS).imp (fun h ↦ ⟨hS, h⟩) fun h ↦ h2 ▸ ⟨hS, h⟩⟩
  have : Finite T := hT.to_subtype
  have h1 (t : T) : ∃ S ∈ r, ∃ k, ∀ s ∈ S, ¬∀ n ∈ s, n ∈ t.val ∧ k ≤ n := by
    obtain ⟨S, hS, h⟩ := hn t t.property
    simp only [Meets, not_forall, not_exists, not_and] at h
    exact ⟨S, hS, h.imp fun k hk s hs h' ↦ by
      obtain ⟨n, hn, h2⟩ := hk s hs
      exact h2 (h' n hn).1 (h' n hn).2⟩
  choose S hS k hk using h1
  obtain ⟨K, hK⟩ := (finite_range k).bddAbove
  obtain ⟨m, ⟨e⟩⟩ := Finite.exists_equiv_fin T
  obtain ⟨t₀, ht₀, -⟩ := hcon b hb hbf ∅ (empty_subset _) finite_empty T hT hbT
  let c (n : ℕ) : Fin m := e (if h : ∃ t : T, n ∈ t.val then h.choose else ⟨t₀, ht₀⟩)
  have hc {n : ℕ} (hn : n ∈ ⋂₀ b) : n ∈ (e.symm (c n)).val := by
    have h : ∃ t : T, n ∈ t.val :=
      let ⟨t, ht, hnt⟩ := hbT hn
      ⟨⟨t, ht⟩, hnt⟩
    simp only [c, dite_eq_left h, Equiv.symm_apply_apply]
    exact h.choose_spec
  obtain ⟨Y, ⟨Z, hZ, hcatch⟩, hY⟩ := hgood b hb hbf (r ∩ (R ∪ reqs F)) inter_subset_right
    (hrf.inter_of_left _) J hJF hJ K m fun H ↦
      exists_mem_bundle (fun f hf ↦ hw f (hJF hf)) hJ hb hbf (hrf.inter_of_left _)
        (hcon.mono (union_subset inter_subset_right ((reqs_mono hJF).trans subset_union_right)))
        K m H
  obtain ⟨i, h2, h3⟩ := hcatch c
  have h4 {n : ℕ} (hn : n ∈ ⋂₀ b ∧ K ≤ n ∧ c n = i) :
      n ∈ (e.symm i).val ∧ k (e.symm i) ≤ n :=
    ⟨hn.2.2 ▸ hc hn.1, (hK ⟨_, rfl⟩).trans hn.2.1⟩
  obtain h5 | ⟨f, hf, h5⟩ := hJr (hS (e.symm i))
  · obtain ⟨s, hs, h6⟩ := h2 _ h5
    exact hk _ s hs fun n hn ↦ h4 (h6 n hn)
  · obtain ⟨p, hp, ⟨H, hpH⟩, h6⟩ := h3 f hf
    exact hk _ p.1 (h5 ▸ ⟨H, p.2, hpH, fun y hy ↦ hY y ((hZ y).mpr ⟨p, hp, hy⟩)⟩)
      fun n hn ↦ h4 (h6 n hn)

/-- A maximal set of proposals whose requirements can be added to consistent requirements. It does
not depend on the hit points. Any ultrafilter which satisfies the requirements of a further proposal
at all indices, together with the requirements given by the maximal set, already treats this
proposal. -/
theorem exists_maximal (F : Set (Proposal ι P)) (hcon : Consistent B R) :
    ∃ Φ ⊆ F, Consistent B (R ∪ reqs Φ) ∧ ∀ D : Ultrafilter ℕ, (∀ A ∈ B, A ∈ D) →
      (∀ S ∈ R ∪ reqs Φ, ∀ A ∈ D, Meets S A) →
        ∀ f ∈ F, (∀ H, ∀ A ∈ D, Meets (req f H) A) → f ∈ Φ := by
  have hempty : reqs (∅ : Set (Proposal ι P)) = ∅ := by
    ext S
    simp [reqs]
  obtain ⟨Φ, -, hΦ⟩ := zorn_subset_nonempty
    {Φ : Set (Proposal ι P) | Φ ⊆ F ∧ Consistent B (R ∪ reqs Φ)} (fun c hc hch hne ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun Φ hΦ ↦ (hc hΦ).1, ?_⟩, fun Φ hΦ ↦ subset_sUnion_of_mem hΦ⟩
      have h1 : R ∪ reqs (⋃₀ c) = ⋃₀ ((fun Φ ↦ R ∪ reqs Φ) '' c) := by
        ext S
        obtain ⟨Φ₀, hΦ₀⟩ := hne
        simp only [reqs, mem_union, mem_ofPred_eq, mem_sUnion, mem_image, exists_exists_and_eq_and]
        constructor
        · rintro (h | ⟨f, ⟨Φ, hΦ, hf⟩, H, h⟩)
          exacts [⟨Φ₀, hΦ₀, Or.inl h⟩, ⟨Φ, hΦ, Or.inr ⟨f, hf, H, h⟩⟩]
        · rintro ⟨Φ, hΦ, h | ⟨f, hf, H, h⟩⟩
          exacts [Or.inl h, Or.inr ⟨f, ⟨Φ, hΦ, hf⟩, H, h⟩]
      rw [h1]
      refine consistent_sUnion (hne.image _) ?_ ?_
      · rintro _ ⟨Φ, hΦ, rfl⟩ _ ⟨Φ', hΦ', rfl⟩
        obtain ⟨Φ'', h2, h3, h4⟩ := hch.directedOn _ hΦ _ hΦ'
        exact ⟨_, ⟨Φ'', h2, rfl⟩, union_subset_union_right _ (reqs_mono h3),
          union_subset_union_right _ (reqs_mono h4)⟩
      · rintro _ ⟨Φ, hΦ, rfl⟩
        exact (hc hΦ).2) ∅ ⟨empty_subset _, by simpa [hempty] using hcon⟩
  refine ⟨Φ, hΦ.prop.1, hΦ.prop.2, fun D hB hD f hf hfD ↦ ?_⟩
  refine hΦ.le_of_ge ⟨insert_subset hf hΦ.prop.1, consistent_iff_exists_ultrafilter.mpr
    ⟨D, hB, ?_⟩⟩ (subset_insert f Φ) (mem_insert f Φ)
  rintro S (hS | ⟨g, rfl | hg, H, rfl⟩)
  exacts [hD S (Or.inl hS), hfD H, hD _ (Or.inr ⟨g, hg, H, rfl⟩)]

/-- One step of the construction, for a family of possible sets of hit points. For each `e` there
are requirements `R' e`, which contain `R`. They are consistent if the proposals are good for the
hit points `hit e`. For each ultrafilter that satisfies them and contains `B`, and for each proposal
whose requirements at all indices are satisfied, the requirement for the points in `hit e` is
satisfied. The choice of `e` can thus be made after the construction of the requirements. -/
theorem exists_step {E : Type*} (hit : E → Set P)
    (hw : ∀ f ∈ F, ∀ H, ∀ p ∈ f H, ∀ y ∈ p.2, y ∉ w H) (hcon : Consistent B R) :
    ∃ R' : E → Set (Set (Finset ℕ)), ∀ e, R ⊆ R' e ∧
      (Good B R F w (hit e) → Consistent B (R' e)) ∧
      ∀ D : Ultrafilter ℕ, (∀ A ∈ B, A ∈ D) → (∀ S ∈ R' e, ∀ A ∈ D, Meets S A) →
        ∀ f ∈ F, (∀ H, ∀ A ∈ D, Meets (req f H) A) → ∀ A ∈ D, Meets (hits (hit e) f) A := by
  obtain ⟨Φ, hΦF, hΦ, hmax⟩ := exists_maximal F hcon
  refine ⟨fun e ↦ R ∪ reqs Φ ∪ hits (hit e) '' Φ, fun e ↦
    ⟨subset_union_left.trans subset_union_left, fun hgood ↦ ?_, fun D hB hD f hf hfD ↦ ?_⟩⟩
  · exact consistent_hits (fun f hf ↦ hw f (hΦF hf)) (fun b hb hbf r hr hrf J hJ ↦
      hgood b hb hbf r (hr.trans (union_subset_union_right _ (reqs_mono hΦF))) hrf J
        (hJ.trans hΦF)) hΦ
  · exact hD _ (Or.inr ⟨f, hmax D hB (fun S hS ↦ hD S (Or.inl hS)) f hf hfD, rfl⟩)

end Proposal

end TopologyByExample.GoodnessModels
