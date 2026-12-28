/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.DensityUnary
import Mathlib.Data.Finset.Max

/-!
# Simultaneous finite prescriptions

At a stage introducing a family Dᵢ of tests, we may name any finite
intersection from Dᵢ. To force finitely many tests into a run, consider
the last stage they use and reduce their joint intersection to the
union of the preceding families. Prescribe all earlier tests together
with this reduction by induction. Naming the remaining tests at the
last stage now guarantees acceptance.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.DensityReduction

section

variable {X I : Type} [LinearOrder I] [WellFoundedLT I]

/-- Check every finite list of earlier accepted tests. -/
private def test (V : I → Set X) (i : I) (h : ∀ j, j < i → Prop) : Prop :=
  ∀ F : Set (Set X), F.Finite →
    (∀ W ∈ F, ∃ j, ∃ hj : j < i, h j hj ∧ V j = W) →
    (V i ∩ ⋂₀ F).Nonempty

/-- Greedily accept compatible choices in increasing order. -/
private def accepted (V : I → Set X) : I → Prop :=
  wellFounded_lt.fix (C := fun _ => Prop) (test V)

/-- The recursion equation for acceptance. -/
private theorem accepted_iff (V : I → Set X) (i : I) :
    accepted V i ↔ ∀ F : Set (Set X), F.Finite →
      (∀ W ∈ F, ∃ j < i, accepted V j ∧ V j = W) →
      (V i ∩ ⋂₀ F).Nonempty := by
  conv_lhs => unfold accepted; rw [WellFounded.fix_eq]
  simp only [test, accepted, exists_prop]

/-- Every finite subfamily of accepted tests has a common point. -/
private theorem centered [Nonempty X] (V : I → Set X)
    (F : Set (Set X)) (hf : F.Finite)
    (hs : ∀ W ∈ F, ∃ i, accepted V i ∧ V i = W) : (⋂₀ F).Nonempty := by
  classical
  rcases F.eq_empty_or_nonempty with rfl | hne
  · simp
  let := hf.to_subtype
  let := Fintype.ofFinite F
  choose k hk he using fun W : F => hs W W.property
  obtain ⟨s, _, hm⟩ := Finset.exists_max_image Finset.univ k
    ⟨⟨_, hne.choose_spec⟩, Finset.mem_univ _⟩
  let A := {W ∈ F | W ≠ V (k s)}
  have hA : ∀ W ∈ A, ∃ j < k s, accepted V j ∧ V j = W := by
    intro W hw
    let a : F := ⟨W, hw.1⟩
    refine ⟨k a, lt_of_le_of_ne (hm a (Finset.mem_univ _)) ?_, hk a, he a⟩
    intro h
    exact hw.2 ((he a).symm.trans (congrArg V h))
  obtain ⟨x, hx, h⟩ := (accepted_iff V (k s)).mp (hk s) A
    (hf.subset (sep_subset _ _)) hA
  refine ⟨x, mem_sInter.mpr fun W hw => ?_⟩
  by_cases he : W = V (k s)
  · rwa [he]
  exact mem_sInter.mp h W ⟨hw, he⟩

variable [TopologicalSpace X] [Nonempty X]

/-- One point lies in the closures of all accepted tests. -/
private theorem common_point [CompactSpace X] (V : I → Set X) :
    ∃ x, ∀ i, accepted V i → x ∈ closure (V i) := by
  classical
  let S := {A : Set X | ∃ i, accepted V i ∧ A = closure (V i)}
  have hs : ∀ A ∈ S, IsClosed A := by
    rintro _ ⟨i, _, rfl⟩
    exact isClosed_closure
  have ht : (⋂₀ S).Nonempty := by
    refine CompactSpace.nonempty_sInter hs ?_
    intro T hT hf
    choose j hj he using fun W : T => hT W.property
    let := hf.to_subtype
    have hn := centered V (range fun W : T => V (j W)) (finite_range _)
      (by rintro _ ⟨W, rfl⟩; exact ⟨_, hj W, rfl⟩)
    obtain ⟨x, hx⟩ := hn
    refine ⟨x, mem_sInter.mpr fun W hw => ?_⟩
    let a : T := ⟨W, hw⟩
    change x ∈ a.val
    rw [he a]
    exact subset_closure (mem_sInter.mp hx _ (mem_range_self a))
  obtain ⟨x, hx⟩ := ht
  exact ⟨x, fun i hi => mem_sInter.mp hx _ ⟨i, hi, rfl⟩⟩

end

variable {M I J : Type} [LinearOrder I] [WellFoundedLT I] [Nonempty M]

private theorem covers_meet (V : I → Set M)
    (B : Set (Set M)) (hb : B.Finite)
    (hs : ∀ W ∈ B, ∃ j, accepted V j ∧ V j ⊆ W) : (⋂₀ B).Nonempty := by
  choose j hj ht using fun W : B => hs W W.property
  let := hb.to_subtype
  obtain ⟨x, hx⟩ := centered V (range fun W : B => V (j W)) (finite_range _)
    (by rintro _ ⟨W, rfl⟩; exact ⟨_, hj W, rfl⟩)
  exact ⟨x, mem_sInter.mpr fun W hw => ht ⟨W, hw⟩
    (mem_sInter.mp hx _ (mem_range_self (⟨W, hw⟩ : B)))⟩

private theorem accept_batch (V : I → Set M) (i : I) (D : Set (Set M))
    (hp : ∀ j < i, ∃ E : Set (Set M), E.Finite ∧ E ⊆ D ∧ V j = ⋂₀ E)
    (A : Set (Set M)) (ha : A.Finite)
    (hforce : ∀ W ∈ A, ∃ j, accepted V j ∧ V j ⊆ W)
    (hr : ∀ B : Set (Set M), B.Finite → B ⊆ D →
      ((⋂₀ A) ∩ ⋂₀ B).Nonempty → (V i ∩ ⋂₀ B).Nonempty) :
    accepted V i := by
  rw [accepted_iff]
  intro F hf hs
  choose k hk hka he using fun W : F => hs W W.property
  choose E hE hD hV using fun W : F => hp (k W) (hk W)
  let := hf.to_subtype
  let B := ⋃ W, E W
  have hb : B.Finite := finite_iUnion hE
  have hsub : B ⊆ D := iUnion_subset hD
  have heq : ⋂₀ F = ⋂₀ B := by
    ext x
    constructor
    · intro hx
      refine mem_sInter.mpr fun T hT => ?_
      obtain ⟨W, hw⟩ := mem_iUnion.mp hT
      apply mem_sInter.mp _ T hw
      rw [← hV, he]
      exact mem_sInter.mp hx _ W.property
    intro hx
    refine mem_sInter.mpr fun W hw => ?_
    let a : F := ⟨W, hw⟩
    change x ∈ a.val
    rw [← he a, hV]
    exact mem_sInter.mpr fun T hT => mem_sInter.mp hx T (mem_iUnion.mpr ⟨a, hT⟩)
  rw [heq]
  apply hr B hb hsub
  rw [← heq, ← sInter_union]
  apply covers_meet V _ (ha.union hf)
  intro W hw
  rcases hw with hw | hw
  · exact hforce W hw
  obtain ⟨j, _, hj, rfl⟩ := hs W hw
  exact ⟨j, hj, Subset.rfl⟩

omit [WellFoundedLT I] [Nonempty M] in
private theorem finite_bound (D : I → Set (Set M)) (i : I)
    (A : Set (Set M)) (ha : A.Finite) (hne : A.Nonempty)
    (hs : A ⊆ ⋃ j < i, D j) :
    ∃ k < i, A ⊆ ⋃ j ≤ k, D j := by
  classical
  choose j hj ht using fun W : A => mem_iUnion₂.mp (hs W.property)
  let := ha.to_subtype
  let := Fintype.ofFinite A
  obtain ⟨s, _, h⟩ := Finset.exists_max_image Finset.univ j
    ⟨⟨_, hne.choose_spec⟩, Finset.mem_univ _⟩
  exact ⟨j s, hj s, fun W hw =>
    mem_iUnion₂.mpr ⟨j ⟨W, hw⟩, h _ (Finset.mem_univ _), ht ⟨W, hw⟩⟩⟩

variable [TopologicalSpace M]

private theorem prescribe (P : Set M → Set (Set M)) (hp : UnaryReduction P)
    (D : I → Set (Set M))
    (ho : ∀ i, ∀ V ∈ D i, IsOpen V) (hd : ∀ i, ∀ V ∈ D i, P V ⊆ D i)
    (U : I → J → Set M)
    (hu : ∀ i a, ∃ E : Set (Set M), E.Finite ∧ E ⊆ D i ∧ U i a = ⋂₀ E)
    (he : ∀ i, ∀ E : Set (Set M), E.Finite → E ⊆ D i → ∃ a, U i a = ⋂₀ E)
    (i : I) :
    ∀ F : Set (Set M), F.Finite → F ⊆ (⋃ j ≤ i, D j) → (⋂₀ F).Nonempty →
      ∃ S : Finset I, ∃ d : I → J, (∀ j ∈ S, j ≤ i) ∧
        ∀ c : I → J, (∀ j ∈ S, c j = d j) →
        ∀ W ∈ F, ∃ j, accepted (fun k => U k (c k)) j ∧ U j (c j) ⊆ W := by
  classical
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    intro F hf hs hn
    let B := ⋃ j < i, D j
    have hB (V : Set M) (h : V ∈ B) : IsOpen V := by
      obtain ⟨j, _, hj⟩ := mem_iUnion₂.mp h
      exact ho j V hj
    have hP (V : Set M) (h : V ∈ B) : P V ⊆ B := by
      obtain ⟨j, hj, hV⟩ := mem_iUnion₂.mp h
      exact fun _ hm => mem_iUnion₂.mpr ⟨j, hj, hd j V hV hm⟩
    have hfo : IsOpen (⋂₀ F) := by
      apply hf.isOpen_sInter
      intro V h
      obtain ⟨j, _, hj⟩ := mem_iUnion₂.mp (hs h)
      exact ho j V hj
    obtain ⟨A, ha, hab, ⟨x, hx, hxa⟩, hr⟩ := hp.2.2 B hB hP _ ⟨hfo, hn⟩
    let L := A ∪ (F \ D i)
    have hL : L.Finite := ha.union (hf.subset sdiff_subset)
    have hsub : L ⊆ B := by
      refine union_subset hab ?_
      intro W h
      obtain ⟨j, hj, hW⟩ := mem_iUnion₂.mp (hs h.1)
      have hne : j ≠ i := fun he => h.2 (he ▸ hW)
      exact mem_iUnion₂.mpr ⟨j, lt_of_le_of_ne hj hne, hW⟩
    have hne : (⋂₀ L).Nonempty := by
      refine ⟨x, mem_sInter.mpr ?_⟩
      intro W hw
      rcases hw with hw | hw
      · exact mem_sInter.mp hxa _ hw
      exact mem_sInter.mp hx _ hw.1
    obtain ⟨a, ha'⟩ := he i (F ∩ D i) (hf.subset inter_subset_left) inter_subset_right
    have prior : ∃ S : Finset I, ∃ d : I → J, (∀ j ∈ S, j < i) ∧
        ∀ c : I → J, (∀ j ∈ S, c j = d j) →
        ∀ W ∈ L, ∃ j, accepted (fun k => U k (c k)) j ∧ U j (c j) ⊆ W := by
      rcases L.eq_empty_or_nonempty with h | h
      · refine ⟨∅, fun _ => a, by simp, fun _ _ W hw => ?_⟩
        simp [h] at hw
      obtain ⟨k, hk, hk'⟩ := finite_bound D i L hL h hsub
      obtain ⟨S, d, hS, hd⟩ := ih k hk L hL hk' hne
      exact ⟨S, d, fun j hj => (hS j hj).trans_lt hk, hd⟩
    obtain ⟨S, d, hS, hprior⟩ := prior
    refine ⟨insert i S, Function.update d i a, ?_, fun c hc => ?_⟩
    · intro j hj
      rcases Finset.mem_insert.mp hj with rfl | h
      · exact le_rfl
      exact (hS j h).le
    have hi : U i (c i) = ⋂₀ (F ∩ D i) := by
      have he : c i = a := by simpa using hc i (Finset.mem_insert_self i S)
      rwa [he]
    have hold := hprior c (by
      intro j hj
      rw [hc j (Finset.mem_insert_of_mem hj), Function.update_of_ne (hS j hj).ne])
    have hnew : accepted (fun k => U k (c k)) i := by
      refine accept_batch _ i B ?_ A ha (fun W h => hold W (Or.inl h)) ?_
      · intro j hj
        obtain ⟨E, hE, hd, he⟩ := hu j (c j)
        exact ⟨E, hE, fun _ h => mem_iUnion₂.mpr ⟨j, hj, hd h⟩, he⟩
      intro T ht hT hm
      obtain ⟨y, hy, hY⟩ := hr T ht hT hm
      refine ⟨y, ?_, hY⟩
      rw [hi]
      exact sInter_subset_sInter inter_subset_left hy
    intro W hw
    by_cases h : W ∈ D i
    · refine ⟨i, hnew, ?_⟩
      rw [hi]
      exact sInter_subset_of_mem ⟨hw, h⟩
    exact hold W (Or.inr ⟨hw, h⟩)

/-- One point for each code suffices when the union of any collection
of earlier families admits a finite reduction. -/
theorem batch_points [CompactSpace M] {C : Type} (codes : C → I → J)
    (hc : ∀ F : Finset I, ∀ d : I → J, ∃ c, ∀ i ∈ F, codes c i = d i)
    (P : Set M → Set (Set M)) (hp : UnaryReduction P)
    (D : I → Set (Set M))
    (ho : ∀ i, ∀ V ∈ D i, IsOpen V) (hd : ∀ i, ∀ V ∈ D i, P V ⊆ D i)
    (U : I → J → Set M)
    (hu : ∀ i a, ∃ E : Set (Set M), E.Finite ∧ E ⊆ D i ∧ U i a = ⋂₀ E)
    (he : ∀ i, ∀ E : Set (Set M), E.Finite → E ⊆ D i → ∃ a, U i a = ⋂₀ E) :
    ∃ p : C → M, ∀ i, ∀ W ∈ D i, W.Nonempty → ∃ c, p c ∈ closure W := by
  choose p hx using fun c => common_point (fun i => U i (codes c i))
  refine ⟨p, fun i W hw hn => ?_⟩
  obtain ⟨S, d, _, hs⟩ := prescribe P hp D ho hd U hu he i {W}
    (finite_singleton _) (singleton_subset_iff.mpr (mem_iUnion₂.mpr ⟨i, le_rfl, hw⟩))
    (by simpa)
  obtain ⟨c, hc⟩ := hc S d
  obtain ⟨j, ha, ht⟩ := hs _ hc W (mem_singleton W)
  exact ⟨c, closure_mono ht (hx c j ha)⟩

end TopologyByExample.OpenProblems.Resolved.DensityReduction

end
