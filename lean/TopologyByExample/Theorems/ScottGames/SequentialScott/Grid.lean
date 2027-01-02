/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeDcpo

/-!
# Profiles of tokens

The abstract construction separates the combinatorics of approximating sets of ranks
from the order, the two sorts of chains and the topological argument.

Adapted from the rational-height version of Zhengmao He’s construction in
TopologyByExample.Spaces.HeOrder and HeCompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.SequentialScott.Tokens

/-- A rational height together with a column index. -/
abbrev Cell := ℚ × ℕ
/-- An individual coordinate in the membership cube. -/
abbrev Token (R : Type) := Cell × R
/-- A point profile, represented by its set of occupied coordinates. -/
abbrev Board (R : Type) := Set (Token R)

variable {R : Type}

/-- The entries present at a specified cell. -/
def row (E : Board R) (c : Cell) : Set R := {a | (c, a) ∈ E}

/-- The coordinatewise ultrafilter limit in the membership cube. -/
def limSet {ι A : Type} (f : Ultrafilter ι) (p : ι → Set A) : Set A :=
  {x | ∀ᶠ i in (f : Filter ι), x ∈ p i}

/-- All occupied cells are strictly above the specified height. -/
def Above (E : Board R) (s : ℚ) := ∀ z ∈ E, s < z.1.1

/-- All occupied ranks are strictly below the bound. -/
def Below (E : Board R) [LinearOrder R] (a : R) := ∀ z ∈ E, z.2 < a

/-- The hypotheses on the two classes of admissible profiles. -/
structure Grid (R : Type) [LinearOrder R] where
  wf : WellFounded ((· < ·) : R → R → Prop)
  later : ∀ u : ℕ → R, ∃ a, ∀ n, u n < a
  /-- The admissibility relation used at the height of a point. -/
  wide : ℚ → Cell → Set R → Prop
  /-- The smaller class of rows used for strict approximations. -/
  narrow : ℚ → Cell → Set R → Prop
  few : #{D : Set R | ∃ s c, wide s c D} ≤ 𝔠
  bound : ∀ {s c D}, wide s c D → ∃ a, ∀ b ∈ D, b < a
  one : ∀ s c a, wide s c {a}
  zero : ∀ s c, narrow s c ∅
  widen : ∀ {s c D}, narrow s c D → wide s c D
  lower : ∀ {s t c D}, s < t → wide t c D → narrow s c D
  limit : ∀ {s c} {ι : Type} (f : Ultrafilter ι) (p : ι → Set R),
    (∀ i, narrow s c (p i)) → narrow s c (limSet f p)
  select : ∀ {s} {ι : Type} (f : Ultrafilter ι) (p : ι → Board R),
    (∀ i, Above (p i) s) → (∀ i c, narrow s c (row (p i) c)) →
    ∀ T : ℕ → ι → Prop, (∀ n, ∀ᶠ i in (f : Filter ι), T n i) →
    ∃ (r : ℕ → ι) (A : ℕ → Board R), (∀ n, T n (r n)) ∧
      (∀ n, Above (A n) s) ∧ (∀ n c, wide s c (row (A n) c)) ∧
      Antitone A ∧ (∀ n, p (r n) ⊆ A n) ∧ (∀ z, (∀ n, z ∈ A n) ↔ z ∈ limSet f p)

variable [LinearOrder R] {G : Grid R} {E : Board R} {s : ℚ}

/-- Each row satisfies the wider bound at the given height. -/
def Wide (G : Grid R) (s : ℚ) (E : Board R) := ∀ c, G.wide s c (row E c)

/-- All occupied cells are higher, and every row satisfies the narrower bound. -/
def Strict (G : Grid R) (s : ℚ) (E : Board R) :=
  Above E s ∧ ∀ c, G.narrow s c (row E c)

theorem Strict.wide (h : Strict G s E) : Wide G s E :=
  fun c ↦ G.widen (h.2 c)

theorem strict_empty (G : Grid R) (s : ℚ) : Strict G s ∅ :=
  ⟨fun _ h ↦ h.elim, fun _ ↦ G.zero _ _⟩

theorem strict_lim {ι : Type} (f : Ultrafilter ι) (p : ι → Board R)
    (h : ∀ i, Strict G s (p i)) : Strict G s (limSet f p) := by
  refine ⟨fun z hz ↦ ?_, fun c ↦ G.limit f (fun i ↦ row (p i) c) fun i ↦ (h i).2 c⟩
  obtain ⟨i, hi⟩ := (show ∀ᶠ i in (f : Filter ι), z ∈ p i from hz).exists
  exact (h i).1 z hi

theorem Grid.past (G : Grid R) {ι : Type} [Countable ι] [Nonempty ι] (u : ι → R) :
    ∃ a, ∀ i, u i < a := by
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  obtain ⟨a, h⟩ := G.later (u ∘ e)
  exact ⟨a, fun i ↦ by obtain ⟨n, rfl⟩ := he i; exact h n⟩

theorem Wide.bound (h : Wide G s E) : ∃ a, Below E a := by
  choose b hb using fun c ↦ G.bound (h c)
  obtain ⟨a, ha⟩ := G.past b
  exact ⟨a, fun z hz ↦ (hb z.1 z.2 hz).trans (ha z.1)⟩

/-- Code the countably many external profiles of a chain by one set of naturals. -/
def Tables (G : Grid R) := ℕ → Cell → {D : Set R | ∃ s c, G.wide s c D}

theorem seq_small {α β : Type} [Countable α] (h : #β ≤ 𝔠) : #(α → β) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right h).trans <|
    (power_le_power_left (aleph0_pos.trans_le aleph0_le_continuum).ne'
      (show #α ≤ ℵ₀ from mk_le_aleph0)).trans_eq
      continuum_power_aleph0

theorem tables_small (G : Grid R) : #(Tables G) ≤ #(Set ℕ) := by
  rw [mk_set, mk_nat, two_power_aleph0]
  exact seq_small (seq_small G.few)

/-- Assign distinct binary sequences to distinct tables. -/
def code (G : Grid R) : Tables G ↪ Set ℕ := Classical.choice (tables_small G)

/-- The table of all rows in a sequence of admissible profiles. -/
def table (G : Grid R) (A : ℕ → Board R) (h : ∀ n, ∃ s, Wide G s (A n)) : Tables G :=
  fun n c ↦ ⟨row (A n) c, by obtain ⟨s, hs⟩ := h n; exact ⟨s, c, hs c⟩⟩

theorem code_inj {A B : ℕ → Board R} {ha : ∀ n, ∃ s, Wide G s (A n)}
    {hb : ∀ n, ∃ s, Wide G s (B n)} (h : code G (table G A ha) = code G (table G B hb)) :
    A = B := by
  have he := (code G).injective h
  ext n z
  exact Set.ext_iff.mp (congrArg Subtype.val (congrFun (congrFun he n) z.1)) z.2

/-- Index zero is reserved for labels. Two different codes eventually have
disjoint index sets. -/
def tag (S : Set ℕ) (n : ℕ) : ℕ := by
  classical
  exact Encodable.encode (n, (Finset.range n).filter (· ∈ S)) + 1

theorem tag_pos (S : Set ℕ) (n : ℕ) : 0 < tag S n := Nat.zero_lt_succ _

theorem tag_eq {S T : Set ℕ} {m n : ℕ} (h : tag S m = tag T n) :
    m = n ∧ ∀ j < m, j ∈ S ↔ j ∈ T := by
  classical
  obtain ⟨e, h'⟩ := Prod.mk.inj (Encodable.encode_injective (Nat.succ.inj h))
  subst n
  exact ⟨rfl, fun j hj ↦ by simpa [hj] using Finset.ext_iff.mp h' j⟩

end TopologyByExample.SequentialScott.Tokens
