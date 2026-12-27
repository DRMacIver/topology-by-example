/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PowerRowsFilters

/-!
# Simultaneous decisions by distinct late rows

Freeze the rows one at a time, in chronological order. The induction
retains compatibility with every tuple of conditions realized by the given rows.
An alleged obstruction at the next slot can then be added to its condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal

namespace TopologyByExample.PowerRows

open WideLindelof OrdinalCombinatorics

variable {m : Matrix} {n : ℕ} {Q : Set (Pattern n)} {d : I}

/-- The prescribed tuple realizes the pattern slot by slot. -/
def Meets (Y : Fin n → Row) (p : Pattern n) : Prop := ∀ j, Realizes (Y j) (p j)

/-- Every realizable tuple of local restrictions leaves some member of the family
whose rules agree with them on overlaps. -/
def ConsistentAt (Y : Fin n → Row) (Q : Set (Pattern n)) : Prop :=
  ∀ p, Meets Y p → (restrictTo Q p).Nonempty

private def Partial (Y : Fin n → Row) (Q : Set (Pattern n)) (S : Finset (Fin n)) : Prop :=
  ∀ p, Meets Y p → ∃ q ∈ restrictTo Q p, ∀ j ∈ S, Realizes (Y j) (q j)

private theorem advance {Y : Fin n → Row} {S : Finset (Fin n)} (k : Fin n)
    (hQ : ∀ q ∈ Q, ∀ j, ∃ w, Realizes w (q j))
    (hd : ∀ p, Decides (Y k) (projection (restrictTo Q p) k S fun j ↦ Y j))
    (hS : Partial Y Q S) : Partial Y Q (insert k S) := by
  classical
  intro p hp
  rcases hd p with ⟨_, ⟨q, ⟨hq, hs⟩, rfl⟩, hy⟩ | ⟨r, hr, hn⟩
  · refine ⟨q, hq, fun j hj ↦ ?_⟩
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact hy
    exact hs ⟨j, hj⟩
  let f : Pattern n := fun j ↦ if j = k then p j ∪ r else p j
  have hsub (j : Fin n) : p j ⊆ f j := by
    unfold f
    split
    · exact Finset.subset_union_left
    exact Finset.Subset.refl _
  have hf : Meets Y f := by
    intro j
    unfold f
    split
    · next he =>
        subst j
        exact fun t ht ↦ (Finset.mem_union.mp ht).elim (hp k t) (hr t)
    exact hp j
  obtain ⟨q, ⟨hq, ha⟩, hs⟩ := hS f hf
  have hm : q k ∈ projection (restrictTo Q p) k S (fun j ↦ Y j) :=
    ⟨q, ⟨⟨hq, fun j s ht ↦ ha j s (hsub j ht)⟩, fun j ↦ hs j j.property⟩, rfl⟩
  obtain ⟨w, hw⟩ := hQ q hq k
  obtain ⟨v, hv, hv'⟩ := (ha k).compatible (hf k) hw
  have hrt : r ⊆ f k := by simp only [f, ↓reduceIte]; exact Finset.subset_union_right
  exact (hn _ hm v (fun t ht ↦ hv t (hrt ht)) hv').elim

private theorem realize {e : Fin n → I} (he : Injective e) {Y : Fin n → Row}
    (hQ : ∀ q ∈ Q, ∀ j, ∃ w, Realizes w (q j))
    (hd : ∀ (k : Fin n) (S : Finset (Fin n)), (∀ j ∈ S, e j < e k) →
      ∀ p, Decides (Y k) (projection (restrictTo Q p) k S fun j ↦ Y j))
    (h : ConsistentAt Y Q) : ∃ q ∈ Q, Meets Y q := by
  classical
  have hp (S : Finset (Fin n)) : Partial Y Q S := by
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      rcases S.eq_empty_or_nonempty with rfl | hS
      · intro p hr
        obtain ⟨q, hq⟩ := h p hr
        exact ⟨q, hq, by simp⟩
      obtain ⟨k, hk, hmax⟩ := S.exists_max_image e hS
      have hl (j) (hj : j ∈ S.erase k) : e j < e k := by
        obtain ⟨hne, hs⟩ := Finset.mem_erase.mp hj
        exact lt_of_le_of_ne (hmax j hs) (he.ne hne)
      simpa only [Finset.insert_erase hk] using
        advance k hQ (hd k _ hl) (ih _ (Finset.erase_ssubset hk))
  obtain ⟨q, hq, hy⟩ := hp Finset.univ (fun _ ↦ ∅) (by simp [Meets, Realizes])
  exact ⟨q, hq.1, fun j ↦ hy j (Finset.mem_univ j)⟩

/-- A countable request at one height applies simultaneously to every tuple
of distinct sufficiently late indices. -/
theorem simultaneous (h : Prepared m) (hc : Q.Countable) (hd : UniformHeight Q d)
    (hQ : ∀ q ∈ Q, ∀ j, ∃ w, Realizes w (q j)) :
    ∃ b : I, ∀ e : Fin n → I, Injective e → (∀ j, b < e j) →
      ConsistentAt (m.row ∘ e) Q → ∃ q ∈ Q, Meets (m.row ∘ e) q := by
  classical
  have hs : ∀ R ∈ range (restrictTo Q), Set.Countable R := by
    rintro _ ⟨p, rfl⟩
    exact hc.mono (sep_subset _ _)
  choose a ha using fun R hR ↦ h R (hs R hR)
  have hcount : Countable (range (restrictTo Q)) := (countable_restrictions hc hd).to_subtype
  obtain ⟨b, hb⟩ := exists_bound_of_countable
    (countable_range (fun R : range (restrictTo Q) ↦ a R R.property))
  refine ⟨b, fun e he hl ↦ realize he hQ ?_⟩
  intro k S hS p
  have hb' := hb (mem_range_self (f := fun R : range (restrictTo Q) ↦
    a R R.property) ⟨_, mem_range_self p⟩)
  exact ha _ (mem_range_self p) _ (hb'.trans (hl k)) k S fun j ↦ ⟨e j, hS j j.property⟩

end TopologyByExample.PowerRows
