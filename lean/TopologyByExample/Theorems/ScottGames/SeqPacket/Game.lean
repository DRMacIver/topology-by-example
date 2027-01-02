/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.SeqPacket.Obstruction
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# The packet example is not a W-space

Only countably many replies are needed to defeat each purported winning
neighbourhood strategy. The statement Wins is the field of WSpace in
TopologyByExample.Theorems.PointGames with the history inlined.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.SeqPacket

open PacketScott

namespace Game

/-- The alphabet used in the first test. -/
abbrev Letter := He.Letter 0
/-- Rational endpoints and a prescribed letter. -/
abbrev CutPair := ℚ × ℚ × Letter
/-- A member of a fixed countable supply of replies. -/
abbrev Reply := CutPair × ℕ

/-- The one possibly occupied cell of the strict part. -/
def focus : Cell := (2, 0)

/-- One test detecting the chosen rank. -/
def demand (a : Level) : Token Level := (focus, a, 0, 0)

/-- The countable pool of replies uses rational intervals and a single
colour. All other entries may use the representative's markers. -/
def rule (v : CutPair) : Rule where
  g := mark (representative 0 v.2.2)
  left := ⟨Iio (v.2.1 : ℝ), IsLowerSet.Iio _⟩
  right := ⟨Iio (-(v.1 : ℝ)), IsLowerSet.Iio _⟩

/-- Restrict the occupied cell by the two cuts and the masks. -/
def plan (v : CutPair) : Board Level := {z | z.1 = focus ∧ z.2 ∈ accept (rule v)}

theorem legal (v : CutPair) : Strict grid 1 (plan v) := by
  constructor
  · intro z hz
    exact (show (1 : ℚ) < 2 by norm_num).trans_eq (congrArg Prod.fst hz.1.symm)
  intro c
  by_cases hc : c = focus
  · subst c
    exact ⟨rule v, size_mono (He.gap (by norm_num : (1 : ℚ) < 2)).le (size_mark _ _ _),
      Set.ext fun z ↦ ⟨fun h ↦ ⟨rfl, h⟩, fun h ↦ h.2⟩⟩
  rw [show row (plan v) c = ∅ from eq_empty_iff_forall_notMem.mpr fun _ h ↦ hc h.1]
  exact grid.zero _ _

/-- Give the possible replies distinct ranks above all full packets in the plan. -/
def rank (v : CutPair) (n : ℕ) : Level :=
  jump (legal v).wide.bound.choose {n}

/-- The corresponding reply point. -/
def play (i : Reply) : Space :=
  label (legal i.1) (a := rank i.1 i.2)
    fun c a h ↦ ((legal i.1).wide.bound.choose_spec c a h).trans (jump_high _ _)

theorem pick (a : Level) (s : ℚ) (hs : s < 0) (F : Finset (Token Level))
    (ha : ∀ z ∈ F, z.2.1 < a) :
    ∃ i, play i ∈ W grid s F ∧ demand a ∈ (play i).E := by
  let B := (fun z : Token Level ↦ name z.2.1) '' (F : Set (Token Level))
  have hn : name a ∉ B := by
    rintro ⟨z, hz, he⟩
    exact (ha z hz).ne (name.injective he)
  obtain ⟨l, r, ⟨hl, hr⟩, hm⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    ((F.finite_toSet.image _).isClosed.isOpen_compl.mem_nhds hn)
  obtain ⟨p, hp, hp'⟩ := exists_rat_btwn hl
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hr
  let v : CutPair := (p, q, colour 0 a)
  have hi : Function.Injective (rank v) :=
    fun _ _ e ↦ singleton_injective (jump_sep e)
  obtain ⟨n, hno⟩ := ((F.finite_toSet.image (fun z ↦ z.2.1)).preimage hi.injOn).exists_notMem
  refine ⟨(v, n), ⟨hs.trans zero_lt_one, ?_⟩, Or.inr ⟨rfl, hq, neg_lt_neg hp', ?_⟩⟩
  · intro z hz he
    rcases he with he | he
    · exact hno ⟨z, hz, he.2⟩
    have h1 : name z.2.1 < (q : ℝ) := he.2.1
    have h2 : -name z.2.1 < -(p : ℝ) := he.2.2.1
    exact hm ⟨hp.trans (neg_lt_neg_iff.mp h2), h1.trans hq'⟩ ⟨z, hz, rfl⟩
  change mark a 0 0 ⊆ mark (representative 0 (colour 0 a)) 0 0
  simp [mark, colour_rep]

/-- Even on a fixed countable pool, no countable family of
neighbourhoods forms a base at the chosen point. -/
theorem defeats {ι : Type} [Countable ι] [Nonempty ι] (U : ι → Set Space)
    (h : ∀ i, U i ∈ 𝓝 (peak grid 0)) :
    ∃ V ∈ 𝓝 (peak grid 0), ∀ i, ∃ t, play t ∈ U i ∧ play t ∉ V := by
  classical
  choose A ha ho hx using fun i ↦ mem_nhds_iff.mp (h i)
  choose s F hw he using fun i ↦ basis (ho i) (hx i)
  let D := fun i ↦ insert (peak grid 0).rk ((F i).image fun z ↦ z.2.1)
  have hD (i) : (D i).Nonempty := ⟨_, Finset.mem_insert_self _ _⟩
  obtain ⟨a, hl⟩ := grid.past fun i ↦ (D i).max' (hD i)
  have hn : demand a ∉ (peak grid 0).E := by
    rintro (⟨e, _⟩ | h)
    · norm_num [demand, focus] at e
    exact h.elim
  refine ⟨_, (open_miss _).mem_nhds hn, fun i ↦ ?_⟩
  obtain ⟨t, ht, ht'⟩ := pick a _ (hw i).1 (F i) (fun z hz ↦
    (Finset.le_max' (D i) _ (Finset.mem_insert_of_mem
      (Finset.mem_image_of_mem _ hz))).trans_lt (hl i))
  exact ⟨t, ha i (he i ht), fun h ↦ h ht'⟩

/-- The W game with the past explicitly restricted to the first n replies. -/
def Wins (B : Type) [TopologicalSpace B] :=
  ∀ x : B, ∃ U : (n : ℕ) → (Fin n → B) → Set B,
    (∀ n h, U n h ∈ 𝓝 x) ∧
    ∀ s : ℕ → B, (∀ n, s n ∈ U n (fun i ↦ s i)) → Tendsto s atTop (𝓝 x)

theorem no_strategy : ¬Wins Space := by
  intro h
  obtain ⟨U, hu, hs⟩ := h (peak grid 0)
  let T := Σ n : ℕ, Fin n → Reply
  have : Nonempty T := ⟨⟨0, Fin.elim0⟩⟩
  obtain ⟨V, hv, hp⟩ := defeats (fun v : T ↦ U v.1 (play ∘ v.2)) (fun _ ↦ hu _ _)
  choose f hf hn using hp
  let F (n : ℕ) (a : ∀ i < n, Reply) := f ⟨n, fun i ↦ a i i.isLt⟩
  let r := Nat.lt_wfRel.wf.fix F
  have he (n) : r n = f ⟨n, fun i ↦ r i⟩ := WellFounded.fix_eq _ _ _
  have hm (n) : play (r n) ∈ U n (fun i ↦ play (r i)) := by
    rw [he]
    exact hf ⟨n, fun i ↦ r i⟩
  obtain ⟨n, h⟩ := ((hs (play ∘ r) hm).eventually (eventually_mem_set.mpr hv)).exists
  change play (r n) ∈ V at h
  rw [he] at h
  exact hn _ h

theorem not_w : ¬WSpace Space := fun h ↦ no_strategy h.out

end Game

end TopologyByExample.SeqPacket
