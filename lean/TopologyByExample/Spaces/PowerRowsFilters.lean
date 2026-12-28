/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PowerRowsRequests
public import TopologyByExample.Spaces.WideReflection

/-!
# Countably many restrictions on a simultaneous request

The key simplification comes from restricting to families whose cones are all at one
height. The overlap of any other cone with the family is then determined by an ancestor
of one of the cones in the family. The relevant ancestors form a countable set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal

namespace TopologyByExample.PowerRows

open WideLindelof

/-- Cones that meet must be assigned the same bit. -/
def Agree (r s : Rule) : Prop :=
  (∃ x, x ∈ r.cone ∧ x ∈ s.cone) → r.bit = s.bit

/-- The two conditions prescribe no conflicting bits. -/
def Aligned (p q : Condition) : Prop := ∀ r ∈ p, ∀ s ∈ q, Agree r s

theorem aligned_of_realizes {p q : Condition} {v : Row} (hp : Realizes v p)
    (hq : Realizes v q) : Aligned p q := by
  rintro r hr s hs ⟨x, hx, hy⟩
  exact (hp r hr x hx).symm.trans (hq s hs x hy)

theorem Aligned.compatible {p q : Condition} {v w : Row} (h : Aligned p q)
    (hp : Realizes v p) (hq : Realizes w q) : ∃ z, Realizes z p ∧ Realizes z q := by
  classical
  let z : Row := fun x ↦ if ∃ r ∈ p, x ∈ r.cone then v x else w x
  refine ⟨z, fun r hr x hx ↦ (ite_eq_left (show ∃ r ∈ p, x ∈ r.cone from
    ⟨r, hr, hx⟩)).trans (hp r hr x hx), ?_⟩
  intro s hs x hx
  unfold z
  split
  · rename_i he
    obtain ⟨r, hr, hx'⟩ := he
    exact (hp r hr x hx').trans (h r hr s hs ⟨x, hx', hx⟩)
  exact hq s hs x hx

variable {n : ℕ} {Q : Set (Pattern n)} {d : I}

/-- All rules in the family have the given height. -/
def UniformHeight (Q : Set (Pattern n)) (d : I) : Prop :=
  ∀ q ∈ Q, ∀ j, ∀ r ∈ q j, r.ht = d

private def keep (Q : Set (Pattern n)) (j : Fin n) (r : Rule) : Set (Pattern n) :=
  {q ∈ Q | ∀ s ∈ q j, Agree r s}

/-- For contact with cones at height d one can replace a rule by its restriction
to the shorter of the two heights. -/
private theorem truncate {r s : Rule} {x : Column} (hs : s.ht = d)
    (hrx : x ∈ r.cone) (hsx : x ∈ s.cone) {t : Rule} (ht : t.ht = d) :
    Agree r t ↔ Agree (rule (min r.ht d) s.stem.val r.bit) t := by
  have eq : s.stem.val = x ∩ Iio d := hs ▸ Eq.symm hsx
  have hcut : s.stem.val ∩ Iio (min r.ht d) = x ∩ Iio (min r.ht d) := by
    rw [eq, inter_assoc, inter_eq_self_of_subset_right (Iio_subset_Iio (min_le_right r.ht d))]
  have hx : x ∩ Iio r.ht = r.stem.val := hrx
  have ho (z : Column) (hz : z ∈ r.cone) :
      z ∈ (rule (min r.ht d) s.stem.val r.bit).cone :=
    (cut_mono (min_le_left r.ht d) (Eq.trans hz hx.symm)).trans hcut.symm
  constructor
  · rintro h ⟨z, hz, hzt⟩
    have hz' : z ∩ Iio (min r.ht d) = x ∩ Iio (min r.ht d) := Eq.trans hz hcut
    rcases le_total r.ht d with hle | hle
    · rw [min_eq_left hle] at hz'
      exact h ⟨z, hz'.trans hx, hzt⟩
    rw [min_eq_right hle, ← ht] at hz'
    exact h ⟨x, hrx, hz'.symm.trans hzt⟩
  rintro h ⟨z, hz, hzt⟩
  exact h ⟨z, ho z hz, hzt⟩

private theorem countable_keep (hc : Q.Countable) (hd : UniformHeight Q d) (j : Fin n) :
    (range (keep Q j)).Countable := by
  have he := (countable_Iic d).prod ((hc.biUnion fun q _ ↦
    (q j).countable_toSet).prod (countable_univ (α := Bool)))
  refine ((he.image (fun t ↦ keep Q j (rule t.1 t.2.1.stem.val t.2.2))).insert Q).mono ?_
  rintro _ ⟨r, rfl⟩
  by_cases h : ∃ q ∈ Q, ∃ s ∈ q j, ∃ x, x ∈ r.cone ∧ x ∈ s.cone
  · obtain ⟨q, hq, s, hs, x, hrx, hsx⟩ := h
    refine Or.inr ⟨(min r.ht d, s, r.bit), ⟨min_le_right r.ht d,
      mem_iUnion₂.mpr ⟨q, hq, hs⟩, mem_univ _⟩, ?_⟩
    ext p
    refine and_congr_right fun hp ↦ forall_congr' fun t ↦ forall_congr' fun ht ↦ ?_
    exact (truncate (hd q hq j s hs) hrx hsx (hd p hp j t ht)).symm
  exact Or.inl (Set.Subset.antisymm (sep_subset _ _) fun q hq ↦ ⟨hq, fun s hs ho ↦
    (h ⟨q, hq, s, hs, ho⟩).elim⟩)

/-- Retain the members that agree coordinatewise with a given pattern. -/
def restrictTo (Q : Set (Pattern n)) (p : Pattern n) : Set (Pattern n) :=
  {q ∈ Q | ∀ j, Aligned (p j) (q j)}

/-- At a common height, the restrictions obtained from all possible patterns
of finitely many additional rules form a countable set. -/
theorem countable_restrictions (hc : Q.Countable) (hd : UniformHeight Q d) :
    (range (restrictTo Q)).Countable := by
  classical
  let L := ⋃ j, range (keep Q j)
  have hL : L.Countable := countable_iUnion (countable_keep hc hd)
  refine ((countable_ofPred_finite_subset hL).image fun A ↦ Q ∩ ⋂₀ A).mono ?_
  rintro _ ⟨p, rfl⟩
  let A := ⋃ j, keep Q j '' (p j : Set Rule)
  have hA : A.Finite := finite_iUnion fun j ↦ (p j).finite_toSet.image _
  have hs : A ⊆ L := iUnion_mono fun _ ↦ image_subset_range _ _
  refine ⟨A, ⟨hA, hs⟩, ?_⟩
  ext q
  refine and_congr_right fun hq ↦ ?_
  constructor
  · intro h j r hr
    exact (mem_sInter.mp h _ (mem_iUnion.mpr ⟨j, mem_image_of_mem _ hr⟩)).2
  intro h
  refine mem_sInter.mpr fun V hV ↦ ?_
  obtain ⟨j, r, hr, rfl⟩ := mem_iUnion.mp hV
  exact ⟨hq, h j r hr⟩

end TopologyByExample.PowerRows
