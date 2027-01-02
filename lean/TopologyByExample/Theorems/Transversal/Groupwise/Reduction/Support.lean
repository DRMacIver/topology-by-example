/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Groupwise.Reduction.Branches
public import TopologyByExample.Theorems.Transversal.Apex
public import TopologyByExample.Theorems.Transversal.Submatrix
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.Transversal.Tests

/-!
# A finite set of branches for all rows

Suppose infinitely many branches each meet some row infinitely.
Choose infinite parts of those intersections so that each branch misses
all sufficiently late choices. Every converging set then does too.
This contradicts the full thinning hypothesis even if the rows overlap.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal

open CardinalCharacteristics

/-- One cannot thin a sequence of rows, even with repetitions, to
infinite sets that every converging set eventually misses. -/
theorem HasFull.no_escape {X : Type*} [TopologicalSpace X] {x : X}
    {s t : ℕ → Set X} (ht : HasFull x s) (hs : Rows x s)
    (r : ℕ → ℕ) (hsub : ∀ n, t n ⊆ s (r n)) (hin : ∀ n, (t n).Infinite)
    (he : ∀ A, Converges x A → ∀ᶠ n in atTop, Disjoint A (t n)) : False := by
  have hr : Tendsto r atTop atTop := by
    refine tendsto_atTop.2 fun k ↦ ?_
    have h : ∀ᶠ n in atTop, ∀ i ∈ Iio k, Disjoint (s i) (t n) :=
      (finite_Iio k).eventually_all.mpr fun i _ ↦ he _ (hs i).2.2
    refine h.mono fun n hn ↦ le_of_not_gt fun hlt ↦ ?_
    obtain ⟨y, hy⟩ := (hin n).nonempty
    exact disjoint_left.mp (hn (r n) hlt) (hsub n hy) hy
  obtain ⟨p, hp, hpr⟩ := strictMono_subseq_of_tendsto_atTop hr
  have h := ht.reindex hs hpr.injective (r := t ∘ p) fun n ↦ hsub (p n)
  obtain ⟨A, ha, hm⟩ := h _ (fun _ ↦ Subset.rfl) fun n ↦ hin (p n)
  obtain ⟨n, hn⟩ := (hp.tendsto_atTop.eventually (he A ha)).exists
  obtain ⟨y, hy, hyA⟩ := hm n (mem_univ n)
  exact disjoint_left.mp hn hyA hy

namespace Reduction.Branches

variable {I : Type} (B : Branches I) {P : Set ℕ → Prop}
  {s : ℕ → Set ℕ}

private theorem active_finite (hi : #I < boundingNumber)
    (hp : ∀ A, P A → ∃ i, A ⊆ range (B.code i))
    (hs : @Rows ℕ (Apex.top 0 P) 0 s) (ht : @HasFull ℕ (Apex.top 0 P) 0 s) :
    {i | ∃ m, (s m ∩ range (B.code i)).Infinite}.Finite := by
  let := Apex.top 0 P
  by_contra hn
  let R := {i | ∃ m, (s m ∩ range (B.code i)).Infinite}
  let e := (show R.Infinite from hn).natEmbedding R
  let u (n : ℕ) := (e n).val
  have hu : Injective u := Subtype.val_injective.comp e.injective
  choose r hr using fun n ↦ (show ∃ m, (s m ∩ range (B.code (u n))).Infinite from
    (e n).property)
  obtain ⟨t, hsub, hin, hg, he⟩ := B.thin hi hu (fun _ ↦ inter_subset_right) hr
  refine ht.no_escape hs r (fun n ↦ (hsub n).trans inter_subset_left) hin fun A ha ↦ ?_
  let E (m : ℕ) := ⋃ n ≥ m, t n
  have hm : Antitone E := fun _ _ h ↦ iUnion₂_mono' fun n hn ↦ ⟨n, h.trans hn, Subset.rfl⟩
  have hx (x : ℕ) : ∃ m, x ∉ E m := by
    refine ⟨x, fun h ↦ ?_⟩
    obtain ⟨n, hn, hxn⟩ := mem_iUnion₂.mp h
    exact not_lt_of_ge hn (hg n hxn)
  have hP (D : Set ℕ) (hD : P D) : ∃ m, Disjoint D (E m) := by
    obtain ⟨i, hdi⟩ := hp _ hD
    obtain ⟨m, hm⟩ := eventually_atTop.mp (he i)
    refine ⟨m, disjoint_left.mpr fun x hx h ↦ ?_⟩
    obtain ⟨n, hn, hxn⟩ := mem_iUnion₂.mp h
    exact disjoint_left.mp (hm n hn) (hdi hx) hxn
  obtain ⟨m, hm⟩ := Apex.misses 0 P ha E hm hx hP
  exact (eventually_ge_atTop m).mono fun n hn ↦ hm.mono_right
    (fun _ hx ↦ mem_iUnion₂.mpr ⟨n, hn, hx⟩)

/-- Finitely many copies together contain cofinite parts of every row
admitting a convergent hit after arbitrary thinning. -/
theorem finite_support (hi : #I < boundingNumber)
    (hp : ∀ A, P A → ∃ i, A ⊆ range (B.code i))
    (hs : @Rows ℕ (Apex.top 0 P) 0 s) (ht : @HasFull ℕ (Apex.top 0 P) 0 s) :
    ∃ F : Set I, F.Finite ∧ ∀ n, (s n \ ⋃ i ∈ F, range (B.code i)).Finite := by
  let := Apex.top 0 P
  let F := {i | ∃ m, (s m ∩ range (B.code i)).Infinite}
  let K := ⋃ i ∈ F, range (B.code i)
  refine ⟨F, B.active_finite hi hp hs ht, fun n ↦ ?_⟩
  have ho : IsOpen (K ∪ (s n)ᶜ ∪ {0}) := by
    intro _ A ha
    obtain ⟨i, hi⟩ := hp A ha
    by_cases h : i ∈ F
    · have hAK : A ⊆ K := fun _ hx ↦ mem_iUnion₂.mpr ⟨i, h, hi hx⟩
      exact finite_empty.subset fun _ hx ↦ (hx.2 (.inl (.inl (hAK hx.1)))).elim
    have hf : (s n ∩ range (B.code i)).Finite := not_infinite.mp fun hn ↦ h ⟨n, hn⟩
    exact hf.subset fun _ hx ↦ ⟨by_contra fun he ↦ hx.2 (.inl (.inr he)), hi hx.1⟩
  refine (((hs n).2.2 _ (ho.mem_nhds (.inr rfl))).union (finite_singleton 0)).subset ?_
  intro x hx
  exact or_iff_not_imp_right.mpr fun hn ↦ ⟨hx.1,
    not_or.mpr ⟨not_or.mpr ⟨hx.2, not_not.mpr hx.1⟩, hn⟩⟩

end Reduction.Branches

end TopologyByExample.Alpha.Transversal
