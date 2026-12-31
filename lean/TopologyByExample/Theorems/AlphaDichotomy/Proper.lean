/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDichotomy.Transfer

/-!
# Properness of the finite chain forcing

Record predicates asking whether a set of points contains all new
points of an end extension in a specified dense set. Recording witnesses
for the successful tests gives countable responses in the properness
game. The transfer of finite patterns supplies predensity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.AlphaDichotomy

open SetTheory

universe u

namespace System

variable {X : Type u} {D : System X}

open Code

open OrdinalCopies

/-- The acceptance test for a finite pattern. -/
def accepts (E : Set D.Chain) (p : D.Chain) (w : Set X) : Prop :=
  ∃ r ∈ E, p.endExt r ∧ ∀ L ∈ r.val, L ∉ p.val → L.point ∈ w

/-- Codes of a witness when the pattern is accepted. -/
def witness (E : Set D.Chain) (p : D.Chain) (w : Set X) : Set (Code X) :=
  open Classical in
  if h : accepts E p w then h.choose.atoms else ∅

theorem count_witness (E : Set D.Chain) (p : D.Chain) (w : Set X) :
    (witness E p w).Countable := by
  unfold witness
  split
  · exact (Chain.finite_atoms _).countable
  · exact countable_empty

/-- Record each relevant test together with witnesses for accepted patterns. -/
def records (E : Set D.Chain) (s : Set (Code X)) : Set (Code X) :=
  ⋃ p ∈ {p : D.Chain | p.atoms ⊆ s}, insert (rule (accepts E p))
    (⋃ w ∈ {w | Set.Finite w ∧ w ⊆ pt ⁻¹' s}, witness E p w)

/-- Closure rules for constructing a support during the game. -/
def rules (D : System X) : Rules (Set D.Chain) (Code X) where
  base := D.steps
  extra := records
  base_count _ h := D.count_steps h.countable
  extra_count _ _ h := (Chain.count_chains h.countable).biUnion fun _ _ ↦
    ((countable_ofPred_finite_subset (h.countable.preimage
      (show Function.Injective (@pt X) from fun _ _ ↦ pt.inj))).biUnion
        fun _ _ ↦ count_witness _ _ _).insert _

/-- A support records the tests for a move. -/
def Records (M : D.Support) (E : Set D.Chain) : Prop :=
  ∀ s ⊆ M.val, s.Finite → records E s ⊆ M.val

variable {E : Set D.Chain} {M : D.Support} {p : D.Chain}

theorem Records.rule_mem (hm : Records M E) (hp : p.atoms ⊆ M.val) :
    rule (accepts E p) ∈ M.val :=
  hm _ hp p.finite_atoms (mem_iUnion₂.mpr ⟨p, Subset.rfl, mem_insert _ _⟩)

theorem Records.realization (hm : Records M E) (hp : p.atoms ⊆ M.val)
    {w : Set X} (hf : w.Finite) (hw : w ⊆ M.pts) (ha : accepts E p w) :
    ∃ r ∈ E, r.atoms ⊆ M.val ∧ p.endExt r ∧ ∀ L ∈ r.val, L ∉ p.val → L.point ∈ w := by
  let s := p.atoms ∪ pt '' w
  have hs : s ⊆ M.val := union_subset hp (image_subset_iff.mpr hw)
  have ht : s.Finite := p.finite_atoms.union (hf.image _)
  have hu : w ⊆ pt ⁻¹' s := fun _ h ↦ Or.inr (mem_image_of_mem pt h)
  have h : witness E p w ⊆ M.val := by
    refine Subset.trans ?_ (hm s hs ht)
    intro x hx
    exact mem_iUnion₂.mpr ⟨p, subset_union_left,
      mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨w, ⟨hf, hu⟩, hx⟩)⟩
  rw [witness, dite_eq_left ha] at h
  exact ⟨ha.choose, ha.choose_spec.1, h, ha.choose_spec.2⟩

theorem compatible_record (hm : M ∈ p.val) (hp : p ∈ E) (he : Records M E) :
    ∃ s ∈ E, s.atoms ⊆ M.val ∧ Compatible p s := by
  have hl := p.low_mem M hm
  have ha : accepts E (p.low M) (Support.point '' (p.high M).val) := by
    refine ⟨p, hp, p.endExt_low M, fun L h hn ↦ ⟨L, ⟨h, ?_⟩, rfl⟩⟩
    exact le_of_not_gt fun h' ↦ hn ⟨h, h'⟩
  obtain ⟨w, hf, hw, h, hu⟩ := p.transfer M hm (he.rule_mem hl) ha
  obtain ⟨s, hs, hc, hs', hh⟩ := he.realization hl hf hw h
  exact ⟨s, hs, hc, p.compatible M hm s hs' hc fun L ha hb N hn ↦ hu N hn (hh L ha hb)⟩

variable (p : D.Chain)

/-- The hull after the specified finite list of dense sets. -/
def play (L : List (Set D.Chain)) : Set (Code X) :=
  D.rules.hull p.atoms {E | E ∈ L}

theorem play_count (L : List (Set D.Chain)) : (play p L).Countable :=
  D.rules.count p.finite_atoms.countable L.finite_toSet.countable

variable (E : ℕ → Set D.Chain)

/-- The hull including move n. -/
def level (n : ℕ) : Set (Code X) := play p ((List.range (n + 1)).map E)

theorem level_mono : Monotone (level p E) := by
  intro n m h
  apply D.rules.mono
  intro S hs
  obtain ⟨k, hk, rfl⟩ := List.mem_map.mp hs
  exact List.mem_map.mpr ⟨k, List.mem_range.mpr
    ((List.mem_range.mp hk).trans_le (Nat.succ_le_succ h)), rfl⟩

/-- The support given by the union of the successive hulls. -/
def master : D.Support where
  val := ⋃ n, level p E n
  count := countable_iUnion fun _ ↦ play_count _ _
  closed := by
    intro s hs hf
    obtain ⟨n, hn⟩ := finite_stage (level_mono p E) hf hs
    exact fun _ h ↦ mem_iUnion.mpr ⟨n, D.rules.closed p.atoms hn hf (Or.inl h)⟩

theorem master_mem : p.atoms ⊆ (master p E).val :=
  (D.rules.seed _ _).trans (subset_iUnion (level p E) 0)

theorem master_records (n : ℕ) : Records (master p E) (E n) := by
  intro s hs hf
  obtain ⟨m, hm⟩ := finite_stage (level_mono p E) hf hs
  let k := max n m
  have hk : E n ∈ (List.range (k + 1)).map E :=
    List.mem_map.mpr ⟨n, List.mem_range.mpr (Nat.lt_succ_of_le (le_max_left _ _)), rfl⟩
  refine fun _ h ↦ mem_iUnion.mpr ⟨k, ?_⟩
  have hsub : s ⊆ level p E k := hm.trans (level_mono p E (le_max_right _ _))
  exact D.rules.closed p.atoms hsub hf (Or.inr (mem_iUnion₂.mpr ⟨E n, hk, h⟩))

/-- The finite support chains with point membership constraints form a proper forcing. -/
theorem isProper (D : System X) : IsProper D.Chain := by
  intro p
  refine ⟨fun L ↦ {r | r.atoms ⊆ play p L},
    fun L ↦ Chain.count_chains (play_count p L), ?_⟩
  intro E he
  obtain ⟨q, hpq, haq⟩ := p.top (master p E) (master_mem p E)
  refine ⟨q, hpq, ?_⟩
  intro n r hr
  obtain ⟨b, hb, hrb⟩ := he n r
  have ha : master p E ∈ b.val := (le_trans hr hrb).1 haq
  obtain ⟨s, hs, hm, hc⟩ := compatible_record ha hb (master_records p E n)
  obtain ⟨m, hsm⟩ := finite_stage (level_mono p E) s.finite_atoms hm
  exact ⟨s, ⟨hs, mem_iUnion.mpr ⟨m, hsm⟩⟩, Compatible.of_le_left hrb hc⟩

end System

end TopologyByExample.AlphaDichotomy
