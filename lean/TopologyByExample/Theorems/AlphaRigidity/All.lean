/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Labels
public import TopologyByExample.Theorems.AlphaRigidity.Reserve
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# A fully labelled compactification with α₁

Under 𝔭 = 𝔠 the weaker invariant on promises gives an almost disjoint
family indexed by all the Cantor labels whose compactification has even
α₁. It will supply the strongest profile over a common first derivative.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.Alpha.BranchPromises.Heights

open PsiPartitions CardinalCharacteristics Orthogonal

variable {I : Type}

private structure Works (old : I → Entry) (d : Entry) (t : Task) : Prop where
  chosen : Choice (fun i ↦ (old i).keep) (fun i ↦ (old i).point) d.keep d.point d.trace
  orthogonal : ∀ i, (d.keep ∩ (old i).trace).Finite
  capture : (∀ n, (t.2.1 n).Infinite) → (∀ n i, (t.2.1 n ∩ (old i).trace).Finite) →
    (∀ n, (t.2.1 n ∩ d.trace).Finite) → d.keep ⊆ ⋃ n, t.2.1 n ∧ ∀ n, (t.2.1 n \ d.keep).Finite
  request : t.2.1 = dummy → t.2.2 ∉ range (fun i ↦ (old i).point) → d.point = t.2.2

private theorem next_entry (hi : #I < pseudoIntersectionNumber) (old : I → Entry)
    (hr : Available (fun i ↦ (old i).keep) ∅) (t : Task) :
    ∃ d, Available (fun i ↦ (old i).keep) d.keep ∧ Works old d t := by
  let P i := (old i).keep
  let v i := (old i).point
  let s := t.2.1
  by_cases he : (∀ n, (s n).Infinite) ∧ ∀ n i, (s n ∩ (old i).trace).Finite
  · have hd : t.2.1 ≠ dummy := fun h ↦ he.1 0 (by simp [s, h, dummy])
    by_cases hb : ∀ H : Set ℕ, H.Finite → Available P (block s H)
    · obtain ⟨C, hc, hr', ho, hf⟩ := combine hi he.2 hb
      obtain ⟨x, A, ha, _⟩ := choose_label hi hr' v t.2.2
      exact ⟨⟨x, A, C⟩, hr', ha, ho, fun _ _ _ ↦ ⟨hc, hf⟩, fun h ↦ (hd h).elim⟩
    push Not at hb
    obtain ⟨H, hH, hbad⟩ := hb
    obtain ⟨x, A, hA, ha⟩ := choose_inside hi hr v hbad
    refine ⟨⟨x, A, ∅⟩, hr, ha, by simp, fun _ _ hf ↦ (ha.infinite ?_).elim,
      fun h ↦ (hd h).elim⟩
    apply (hH.biUnion (t := fun n ↦ s n ∩ A) (fun n _ ↦ hf n)).subset
    intro z hz
    obtain ⟨n, hn, hz'⟩ := mem_iUnion₂.mp (hA hz)
    exact mem_iUnion₂.mpr ⟨n, hn, hz', hz⟩
  obtain ⟨x, A, ha, hx⟩ := choose_label hi hr v t.2.2
  exact ⟨⟨x, A, ∅⟩, hr, ha, by simp, fun h h' _ ↦ (he ⟨h, h'⟩).elim, fun _ ↦ hx⟩

private theorem exists_entries (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (e : Stage → Task) (f : Stage → Entry), Surjective e ∧
      ∀ a, Works (fun i : Iio a ↦ f i.val) (f a) (e a) := by
  refine run (fun d ↦ copy d.keep) (@Works) ?_ h
  intro I hi old hr t
  have hr' : Available (fun i ↦ (old i).keep) ∅ := available_iff.mpr hr
  obtain ⟨d, hd, hw⟩ := next_entry hi old hr' t
  exact ⟨d, available_iff.mp hd, hw⟩

/-- Under 𝔭 = 𝔠 even α₁ can be attained with a trace over every
Cantor label. -/
theorem exists_family (h : pseudoIntersectionNumber = 𝔠) :
    ∃ A : Labelled, Space .one A.compactum := by
  obtain ⟨e, f, he, hf⟩ := exists_entries h
  have hv : Bijective (fun a ↦ (f a).point) :=
    bijective_limits he (fun a ↦ (hf a).chosen.fresh) (fun a ↦ (hf a).request)
  let A := Labelled.dataOfLimits (u := tag) (fun a ↦ (f a).trace)
    (fun a ↦ (hf a).chosen.infinite) hv.1 (fun a ↦ (hf a).chosen.limit)
  obtain ⟨B, hb⟩ := Labelled.reindex (u := tag) A hv (fun a ↦ (hf a).chosen.limit)
  refine ⟨B, (Labelled.space_iff hb).mpr ?_⟩
  have hkeep (a : Stage) : Avoids (range A.trace) (f a).keep := by
    rintro _ ⟨b, rfl⟩
    rcases lt_trichotomy a b with hlt | rfl | hgt
    · exact (hf b).chosen.previous ⟨a, hlt⟩
    · exact (hf a).chosen.current
    exact (hf a).orthogonal ⟨b, hgt⟩
  apply (Psi.space_iff_selects A.almostDisjoint (converges_iff (range A.trace))).mpr
  intro s hs _
  obtain ⟨a, ha⟩ := he (0, s, fun _ ↦ false)
  have hc := (hf a).capture
  rw [ha] at hc
  have ht (n b) : (s n ∩ (f b).trace).Finite :=
    (converges_iff _ _).mp (hs n).2.2 _ (mem_range_self b)
  obtain ⟨hs', hcap⟩ := hc (fun n ↦ (hs n).2.1) (fun n i ↦ ht n i.val) (fun n ↦ ht n a)
  exact ⟨_, hs', to_countable _, fun h' ↦ (hs 0).2.1 (.of_sdiff (hcap 0) h'),
    (converges_iff _ _).mpr (hkeep a), hcap⟩

end TopologyByExample.Alpha.BranchPromises.Heights
