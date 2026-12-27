/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ReadLabels

/-!
# A persistent relation on blocks of projected rows

Both the relation and witnesses to its positive entries can
be computed in the submodel using the two fixed diagrams.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

/-- The relation used in finite reflection, after translation by b. -/
def probe (L α b P : ZFSet.{u}) := relation D.T (D.blocks α) fun t X ↦
  ∃ d ∈ D.T, ZFSet.pair b (ZFSet.pair t d) ∈ D.switches ∧
  ∃ c ∈ ZFSet.prod D.T D.T, c = ZFSet.pair b d ∧ ∃ Y ∈ powersetIn V L,
    ZFSet.pair d Y ∈ P ∧ ZFSet.pair c (ZFSet.pair X Y) ∈ D.diagram L

/-- Interpretation of a positive entry. -/
theorem mem_probe (hm : Merging D.T) (hb : b ∈ D.T) (ht : t ∈ D.T)
    (ha : α ∈ aleph1In V) (hx : X ∈ D.blocks α) :
    ZFSet.pair t X ∈ D.probe L α b P ↔ dom b ⊆ dom t ∧
      ∃ Y ∈ powersetIn V L, ZFSet.pair (replacePrefix b t) Y ∈ P ∧
        D.Reads (ZFSet.pair b (replacePrefix b t)) X Y := by
  rw [probe, mem_relation, and_iff_right ht, and_iff_right hx]
  constructor
  · rintro ⟨d, _, hd, c, hc, rfl, Y, hy, hp, he⟩
    obtain ⟨_, _, _, hl, rfl⟩ := D.mem_switches.mp hd
    exact ⟨hl, Y, hy, hp, (D.mem_diagram hc ha hx hy).mp he⟩
  rintro ⟨hl, Y, hy, hp, he⟩
  have hd := (D.bare hm).shifted hb ht hl
  have hc := ZFSet.pair_mem_prod.mpr ⟨hb, hd⟩
  exact ⟨_, hd, D.mem_switches.mpr ⟨hb, ht, hd, hl, rfl⟩, _, hc, rfl,
    Y, hy, hp, (D.mem_diagram hc ha hx hy).mpr he⟩

/-- Upward closure of the label request suffices for the record property. -/
theorem record_probe (hm : Merging D.T) (hb : b ∈ D.T) (ha : α ∈ aleph1In V)
    (hk : D.probe L α b P ∈ V)
    (hu : ∀ d ∈ D.T, ∀ e ∈ D.T, d ⊆ e → ∀ Y, ZFSet.pair d Y ∈ P → ZFSet.pair e Y ∈ P) :
    Filters.Record D α (D.probe L α b P) := by
  constructor
  · refine (mem_powersetIn (prod_mem D.tree (b3FinSubsetsIn_mem D.partials_mem))).mpr
      ⟨hk, fun p h ↦ ?_⟩
    unfold probe relation at h
    obtain ⟨t, ht, X, hx, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp h).1
    exact ZFSet.pair_mem_prod.mpr ⟨ht, D.block_sub ha hx⟩
  intro t ht u hu' htu X hx hh
  obtain ⟨hl, Y, hy, hp, he⟩ := (D.mem_probe hm hb ht ha hx).mp hh
  have hl' : dom b ⊆ dom u := fun _ h ↦ dom_sub htu (hl h)
  have hd := (D.bare hm).shift_mono ht hu' htu hb hl
  exact (D.mem_probe hm hb hu' ha hx).mpr ⟨hl', Y, hy,
    hu _ ((D.bare hm).shifted hb ht hl) _ ((D.bare hm).shifted hb hu' hl') hd _ hp,
    D.reads_mono hd he⟩

/-- Closure requirements for the projected relation. -/
structure Informed (K L : ZFSet.{u}) : Prop where
  /-- The tree is present. -/
  tree : D.T ∈ K
  /-- Pairs of nodes. -/
  pairs : ZFSet.prod D.T D.T ∈ K
  /-- The domain of blocks at each earlier level. -/
  blocks : ∀ α ∈ Model.height V K, D.blocks α ∈ K
  /-- The domains of all earlier relations. -/
  domains : ∀ α ∈ Model.height V K, ZFSet.prod D.T (D.blocks α) ∈ K
  /-- Sets of labels. -/
  sets : powersetIn V L ∈ K
  /-- The diagram of prefix replacements. -/
  shifts : D.switches ∈ K
  /-- The diagram of projections. -/
  tests : D.diagram L ∈ K

namespace Informed

variable {D} (H : D.Informed K L) (N : Model V θ K)
    (hb : b ∈ K) (hp : P ∈ K) (ha : α ∈ Model.height V K)
include H N hb hp ha

/-- The relation is in the model. -/
theorem inside : D.probe L α b P ∈ K := by
  have hn : ∃ x, x ∈ K := ⟨b, hb⟩
  have h₁ := H.tree
  have h₂ := H.pairs
  have h₃ := H.sets
  have h₄ := H.shifts
  have h₅ := H.tests
  have h₆ := H.blocks _ ha
  unfold probe relation
  apply sep_mem_model N (H.domains α ha)
  bdef hn

/-- At a node in the model one can also take the set of labels there. -/
theorem witness (hm : Merging D.T) (hb' : b ∈ D.T) (ht : t ∈ D.T)
    (hk : d ∈ K) (he : d = replacePrefix b t)
    (hx : X ∈ D.blocks α) (hxk : X ∈ K) (h : ZFSet.pair t X ∈ D.probe L α b P) :
    ∃ Y ∈ K, Y ∈ powersetIn V L ∧ ZFSet.pair d Y ∈ P ∧ D.Reads (ZFSet.pair b d) X Y := by
  have hα := (ZFSet.mem_inter.mp ha).2
  obtain ⟨hl, Y, hy, hY, hh⟩ := (D.mem_probe hm hb' ht hα hx).mp h
  subst d
  have hc := ZFSet.pair_mem_prod.mpr ⟨hb', (D.bare hm).shifted hb' ht hl⟩
  have hck := N.pair hb hk
  have hn : ∃ a, a ∈ K := ⟨b, hb⟩
  have hv := H.tests
  obtain ⟨Z, hz, hz', hpz, hh'⟩ := pick_bounded N H.sets (R := fun Z ↦
    ZFSet.pair (replacePrefix b t) Z ∈ P ∧
      ZFSet.pair (ZFSet.pair b (replacePrefix b t)) (ZFSet.pair X Z) ∈ D.diagram L)
    (by bdef hn) ⟨Y, hy, hY, (D.mem_diagram hc hα hx hy).mpr hh⟩
  exact ⟨Z, hz, hz', hpz, (D.mem_diagram hc hα hx hz').mp hh'⟩

end Informed

end Chart

end TopologyByExample.Forcing.LevelSelection
