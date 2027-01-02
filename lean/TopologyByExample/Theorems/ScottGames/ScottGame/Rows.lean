/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Luzin
public import TopologyByExample.Theorems.ScottGames.SequentialScott.Basis

/-!
# Countable rows with finite mask requirements

A token imposes a finite demand on each entry of a mask. A row can be
any set obeying a common mask. We use countability of the rows twice,
first for the number of profiles and then to choose an ordinary sequence
of masks with the right membership limit. The estimates on widths are
adapted from the earlier PacketScott construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.ScottGame.Rows

open He PacketScott

variable {A : Type} {r t : ℝ} {s : ℚ} {c : Cell} {D : Set A}

/-- A single mask array handles each of the demands in D. -/
def Fits (w : A → Masks) (r : ℝ) (c : Cell) (D : Set A) : Prop :=
  ∃ g, Size r c g ∧ ∀ a ∈ D, ∀ j k, w a j k ⊆ g j k

/-- Only countably many entries fit any of the wider bounds. -/
def Thin (w : A → Masks) : Prop :=
  ∀ ⦃s c D⦄, Fits w (u s) c D → D.Countable

variable {w : A → Masks}

theorem Fits.mono (h : Fits w r c D) (he : r ≤ t) : Fits w t c D := by
  obtain ⟨g, hg, hex⟩ := h
  exact ⟨g, size_mono he hg, hex⟩

theorem empty (w : A → Masks) (r c) : Fits w r c ∅ :=
  ⟨fun _ _ ↦ ∅, fun _ _ ↦ Nat.zero_le _, fun _ h ↦ h.elim⟩

theorem few (hc : #A ≤ 𝔠) (hw : Thin w) :
    #{D : Set A | ∃ s c, Fits w (u s) c D} ≤ 𝔠 := by
  have h : #(Option A) ≤ 𝔠 := by
    rw [mk_option]
    exact (add_le_add_left hc _).trans_eq (add_eq_left aleph0_le_continuum
      (one_le_aleph0.trans aleph0_le_continuum))
  let d (f : ℕ → Option A) := some ⁻¹' range f
  apply le_trans _ (mk_range_le (f := d) |>.trans (seq_small h))
  apply mk_le_mk_of_subset
  rintro D ⟨s, c, hD⟩
  obtain ⟨f, hf⟩ := (((hw hD).image some).insert none).exists_eq_range (insert_nonempty _ _)
  exact ⟨f, by ext a; simp [d, ← hf]⟩

theorem countable_board {E : Set (Cell × A)} (hw : Thin w)
    (h : ∀ c, Fits w (u s) c {a | (c, a) ∈ E}) : E.Countable := by
  let F (c : Cell) := (Prod.mk c) '' {a | (c, a) ∈ E}
  have hi : (⋃ c, F c).Countable := countable_iUnion fun c ↦ (hw (h c)).image _
  apply hi.mono
  rintro ⟨c, a⟩ ha
  exact mem_iUnion.mpr ⟨c, show (c, a) ∈ F c from ⟨a, ha, rfl⟩⟩

private def asRule (g : Masks) : Rule :=
  ⟨g⟩

variable {ι : Type}

/-- Positive membership in the limit gives every finite demand in
the limiting mask. The converse is unnecessary. -/
theorem limit (f : Ultrafilter ι) (E : ι → Set A) (h : ∀ i, Fits w r c (E i)) :
    Fits w r c (limSet f E) := by
  choose g hg he using h
  let p := asRule ∘ g
  refine ⟨(limitRule f p).g, limit_size f p hg, fun a ha j k ↦ ?_⟩
  obtain ⟨i, hi, hi'⟩ := ((show ∀ᶠ i in (f : Filter ι), a ∈ E i from ha).and
    (entry f p j k)).exists
  rw [← hi']
  exact he i a hi j k

theorem finite_budget (s : ℚ) (n : ℕ) :
    {i : Cell × ℕ × ℕ | cost s (index i.1 i.2.1 i.2.2) ≤ n}.Finite := by
  refine Set.Finite.of_injOn (f := fun i : Cell × ℕ × ℕ ↦ index i.1 i.2.1 i.2.2)
    (fun _ h ↦ h) ?_ (finite_cost s n)
  exact index_inj.injOn

theorem diag (f : Ultrafilter ι) (E : ι → Set A) (hc : ∀ i, (E i).Countable)
    (T : ℕ → ι → Prop) (ht : ∀ n, ∀ᶠ i in (f : Filter ι), T n i) :
    ∃ e : ℕ → ι, (∀ n, T n (e n)) ∧
      ∀ z ∉ limSet f E, ∀ᶠ n in atTop, z ∉ E (e n) := by
  let F i := insert none (some '' E i)
  obtain ⟨e, he, hm⟩ := SequentialScott.diagonal f F
    (fun i ↦ ((hc i).image _).insert _) (fun _ ↦ insert_nonempty _ _) T ht
  refine ⟨e, he, fun a ha ↦ ?_⟩
  have h : ¬∀ᶠ i in (f : Filter ι), some a ∈ F i := by
    simpa [F] using (show ¬∀ᶠ i in (f : Filter ι), a ∈ E i from ha)
  simpa [F] using hm (some a) h

theorem select (hw : Thin w) (f : Ultrafilter ι) (E : ι → Set (Cell × A))
    (hh : ∀ i, ∀ z ∈ E i, s < z.1.1) (h : ∀ i c, Fits w (p s) c {a | (c, a) ∈ E i})
    (T : ℕ → ι → Prop) (ht : ∀ n, ∀ᶠ i in (f : Filter ι), T n i) :
    ∃ (e : ℕ → ι) (B : ℕ → Set (Cell × A)), (∀ n, T n (e n)) ∧
      (∀ n, ∀ z ∈ B n, s < z.1.1) ∧ (∀ n c, Fits w (u s) c {a | (c, a) ∈ B n}) ∧
      Antitone B ∧ (∀ n, E (e n) ⊆ B n) ∧ (∀ z, (∀ n, z ∈ B n) ↔ z ∈ limSet f E) := by
  classical
  choose g hg he using fun c i ↦ h i c
  let P c := asRule ∘ g c
  let goal (v : Cell × ℕ × ℕ) (i : ι) :=
    (P v.1 i).g v.2.1 v.2.2 = (limitRule f (P v.1)).g v.2.1 v.2.2
  obtain ⟨e, hr, hspec⟩ := diag f E
    (fun i ↦ countable_board hw fun c ↦ (h i c).mono (p_lt s).le)
    (fun n i ↦ T n i ∧ ∀ v : Cell × ℕ × ℕ, cost s (index v.1 v.2.1 v.2.2) ≤ n → goal v i)
    (fun n ↦ (ht n).and ((eventually_all_finite (finite_budget s n)).mpr
      fun v _ ↦ entry f (P v.1) v.2.1 v.2.2))
  let B := fun n ↦ limSet f E ∪ ⋃ k ≥ n, E (e k)
  refine ⟨e, B, fun n ↦ (hr n).1, ?_, ?_, ?_,
    fun n _ hz ↦ Or.inr (mem_iUnion₂.mpr ⟨n, le_rfl, hz⟩), fun z ↦ ⟨?_, fun a _ ↦ Or.inl a⟩⟩
  · rintro n z (hz | hz)
    · obtain ⟨i, hi⟩ := (show ∀ᶠ i in (f : Filter ι), z ∈ E i from hz).exists
      exact hh i z hi
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hz
    exact hh (e i) z hi
  · intro n c
    refine ⟨(coverRule s c f (P c) e n).g, cover_size f (P c) (hg c) e n, ?_⟩
    rintro a (ha | ha) j k
    · obtain ⟨i, hi, hi'⟩ := ((show ∀ᶠ i in (f : Filter ι), (c, a) ∈ E i from ha).and
        (entry f (P c) j k)).exists
      exact (he c i a hi j k).trans <| hi'.le.trans Finset.subset_union_left
    obtain ⟨i, hi, ha'⟩ := mem_iUnion₂.mp ha
    apply (he c (e i) a ha' j k).trans
    rcases le_or_gt (cost s (index c j k)) i with hk | hk
    · exact ((hr i).2 (c, j, k) hk).le.trans Finset.subset_union_left
    exact fun _ hx ↦ Finset.mem_union_right _ (Finset.mem_biUnion.mpr
      ⟨i, Finset.mem_Ico.mpr ⟨hi, hk⟩, hx⟩)
  · rintro m n hmn z (hz | hz)
    · exact Or.inl hz
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hz
    exact Or.inr (mem_iUnion₂.mpr ⟨i, hmn.trans hi, hi'⟩)
  intro hz
  by_contra hn
  obtain ⟨n, hne⟩ := eventually_atTop.mp (hspec z hn)
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (Or.resolve_left (hz n) hn)
  exact hne i hi hi'

end TopologyByExample.ScottGame.Rows
