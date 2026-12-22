/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Lists

/-!
# Trees which decide lists of strings

Let a sequence of trees be given, and at each node of the trees a set of codes of lists of strings,
for each place. The codes at a place are all known from some level on. Then the trees read the
sequences of the sets of strings which occur on these lists, and everything is arithmetical in the
trees and the sets of codes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.PointKept

open MeasuredQSet PartitionTight CreatureQSet Encodable RandomGuess

open Classical in
/-- The labels of the immediate successors of `t` in the tree `T`. For other lists we take the
label `0`. -/
noncomputable def succs (T : List ℕ → Prop) (t : List ℕ) : Finset ℕ :=
  if T t then (Finset.range (labels t.length)).filter fun d ↦ T (app t d) else {0}

/-- The strings on the lists with the given codes. -/
def strs (A : ℕ → List ℕ → Set ℕ) (j : ℕ) (v : List ℕ) : Set Str := {σ | ∃ a ∈ A j v, σ ∈ listSet a}

/-- From the level `m` on no new codes at the place `j` occur. -/
def Settled (T : List ℕ → Prop) (A : ℕ → List ℕ → Set ℕ) (j m : ℕ) : Prop :=
  ∀ v, m ≤ v.length → ∀ d, T (app v d) → ∀ a ∈ A j (app v d), a ∈ A j v

/-- The first level from which on no new codes at the place `j` occur. -/
noncomputable def lev (T : List ℕ → Prop) (A : ℕ → List ℕ → Set ℕ) (j : ℕ) : ℕ :=
  sInf {m | Settled T A j m}

/-- The tree `T` decides sets `A j v` of codes of lists of strings of length `l j`. -/
structure Decides (l : ℕ → ℕ) (T : List ℕ → Prop) (A : ℕ → List ℕ → Set ℕ) (w : ℕ → ℕ) : Prop where
  down : ∀ t d, T (app t d) → T t
  next : ∀ t, T t → ∃ d, T (app t d)
  lt : ∀ t d, T (app t d) → d < labels t.length
  mem : ∀ j v, ∀ a ∈ A j v, T v
  up : ∀ j v d, T (app v d) → ∀ a ∈ A j v, a ∈ A j (app v d)
  settled : ∀ j, ∃ m, Settled T A j m
  length : ∀ j v, ∀ σ ∈ strs A j v, σ.length = l j
  card_le : ∀ j v, (strs A j v).encard ≤ w j

variable {l w : ℕ → ℕ} {T : List ℕ → Prop} {A : ℕ → List ℕ → Set ℕ} {t v : List ℕ} {d j m : ℕ}

/-- The labels of the immediate successors of a node. -/
theorem Decides.mem_succs (h : Decides l T A w) (ht : T t) : d ∈ succs T t ↔ T (app t d) := by
  classical
  rw [succs, ite_eq_left ht, Finset.mem_filter, Finset.mem_range]
  exact and_iff_right_of_imp (h.lt t d)

/-- The labels are possible labels. -/
theorem lt_of_mem_succs (h : d ∈ succs T t) : d < labels t.length := by
  classical
  rw [succs] at h
  split_ifs at h
  · exact Finset.mem_range.mp (Finset.mem_filter.mp h).1
  · rw [Finset.mem_singleton.mp h]
    exact labels_pos _

/-- No new codes occur from the first such level on. -/
theorem Decides.settled_lev (h : Decides l T A w) (j : ℕ) : Settled T A j (lev T A j) :=
  Nat.sInf_mem (s := {m | Settled T A j m}) (h.settled j)

/-- The first level is at most any other one. -/
theorem lev_le (h : Settled T A j m) : lev T A j ≤ m := Nat.sInf_le h

/-- **The tree reads the sets of strings.** -/
theorem Decides.reads (h : Decides l T A w) : Reads (succs T) (strs A) (lev T A) w where
  ne t := by
    classical
    by_cases ht : T t
    · obtain ⟨d, hd⟩ := h.next t ht
      exact ⟨d, (h.mem_succs ht).mpr hd⟩
    · rw [succs, ite_eq_right ht]
      exact Finset.singleton_nonempty 0
  stable j σ u hu d hd := by
    by_cases ht : T u
    · have hd := (h.mem_succs ht).mp hd
      exact ⟨fun ⟨a, ha, h1⟩ ↦ ⟨a, h.settled_lev j u hu d hd a ha, h1⟩,
        fun ⟨a, ha, h1⟩ ↦ ⟨a, h.up j u d hd a ha, h1⟩⟩
    · exact ⟨fun ⟨a, ha, _⟩ ↦ (ht (h.down u d (h.mem _ _ a ha))).elim,
        fun ⟨a, ha, _⟩ ↦ (ht (h.mem _ _ a ha)).elim⟩
  card_le := h.card_le

variable {𝒩 : Set (Set ℕ)} {Ts : ℕ → List ℕ → Prop} {As : ℕ → ℕ → List ℕ → Set ℕ}
  {ws : ℕ → ℕ → ℕ}

/-- **Arithmetical sequences of trees which decide lists.** -/
theorem Decides.readsSeq (h : ∀ L, Decides l (Ts L) (As L) (ws L)) (h𝒩 : ArithClosed 𝒩)
    (hT : Ar 𝒩 fun p : ℕ × List ℕ ↦ Ts p.1 p.2)
    (hA : Ar 𝒩 fun p : (ℕ × ℕ) × List ℕ × ℕ ↦ p.2.2 ∈ As p.1.1 p.1.2 p.2.1) :
    ReadsSeq 𝒩 l (fun L ↦ succs (Ts L)) (fun L ↦ strs (As L)) (fun L ↦ lev (Ts L) (As L)) ws := by
  classical
  obtain ⟨F, hF, hFT⟩ : ∃ F : ℕ × List ℕ → Prop, Ar 𝒩 F ∧ ∀ L t, Ts L t ↔ F (L, t) :=
    ⟨_, hT, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨G, hG, hGA⟩ : ∃ G : (ℕ × ℕ) × List ℕ × ℕ → Prop, Ar 𝒩 G ∧
    ∀ L j v a, a ∈ As L j v ↔ G ((L, j), v, a) := ⟨_, hA, fun _ _ _ _ ↦ Iff.rfl⟩
  have hl : Primrec labels := Primrec.nat_iff.mpr primrec_labels
  have happ : Primrec₂ app :=
    Primrec.list_append.comp .fst (Primrec.list_cons.comp .snd (.const []))
  refine ⟨fun L ↦ (h L).reads, fun L ↦ (h L).length, ?_, ?_, ?_⟩
  · have : Ar 𝒩 fun p : ℕ × List ℕ × ℕ ↦ (F (p.1, p.2.1) ∧ p.2.2 < labels p.2.1.length ∧
        F (p.1, app p.2.1 p.2.2)) ∨ (¬ F (p.1, p.2.1) ∧ p.2.2 = 0) := by
      arith h𝒩 [hF, hl, happ]
    refine this.of_iff fun ⟨L, t, d⟩ ↦ ?_
    simp only [← hFT, succs]
    by_cases ht : Ts L t <;> simp [ht]
  · simp only [strs, Set.mem_ofPred_eq, hGA, listSet]
    arith h𝒩 [hG]
  · have h1 : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ Settled (Ts p.1.1) (As p.1.1) p.1.2 p.2 := by
      simp only [Settled, hFT, hGA]
      arith h𝒩 [hF, hG, happ]
    obtain ⟨H, hH, hHs⟩ : ∃ H : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 H ∧
      ∀ L j m, Settled (Ts L) (As L) j m ↔ H ((L, j), m) := ⟨_, h1, fun _ _ _ ↦ Iff.rfl⟩
    have h2 : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ H (p.1, p.2) ∧ ∀ m : ℕ, H (p.1, m) → p.2 ≤ m := by
      arith h𝒩 [hH]
    refine h2.of_iff fun ⟨⟨L, j⟩, m⟩ ↦ ?_
    simp only [← hHs]
    constructor
    · exact fun ⟨h3, h4⟩ ↦ le_antisymm (lev_le h3) (h4 _ ((h L).settled_lev j))
    · rintro rfl
      exact ⟨(h L).settled_lev j, fun m hm ↦ lev_le hm⟩

end TopologyByExample.Forcing.PointKept
