/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Room

/-!
# The simultaneous marking order

Conditions increase both the set of marks and the set of promises.
We attach the fixed data to each condition, so an elementary submodel
containing a condition has the parameters used in the construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The two countable parts of a condition. -/
structure Condition (P : ForcingPoset V) (A a F : ZFSet.{u}) : Prop
    extends Suitable P A a F where
  marks : a ∈ V
  nodes : a ⊆ TreePoset.nodes V
  small : IsCountableIn V a
  family : F ∈ V
  promises : F ⊆ CaptureMarks.promises P A
  countable : IsCountableIn V F

/-- A promise carried by a condition satisfies the density requirements. -/
theorem Condition.promise (h : Condition P A a F) (hz : Z ∈ F) : Promise P A Z :=
  mem_promises.mp (h.promises hz)

/-- The data on nodes and pattern conditions, kept on every condition. -/
def tag (P : ForcingPoset V) (A : ZFSet.{u}) :=
  ZFSet.pair (ZFSet.pair P.P P.le) (ZFSet.pair A (fins V))

/-- The tag belongs to the model. -/
theorem tag_mem (P : ForcingPoset V) (ha : A ∈ V) : tag P A ∈ V :=
  pair_mem (pair_mem P.P_mem P.le_mem) (pair_mem ha fins_mem)

/-- Package the data of a condition. -/
def pack (P : ForcingPoset V) (A a F : ZFSet.{u}) :=
  ZFSet.pair (tag P A) (ZFSet.pair a F)

/-- The possible pairs of marks and promises. -/
def states (P : ForcingPoset V) (A : ZFSet.{u}) :=
  ZFSet.pairSep (Suitable P A) (ctbl V (nodes V)) (ctbl V (promises P A))

/-- The set of possible pairs is internal. -/
theorem states_mem (P : ForcingPoset V) (ha : A ∈ V) : states P A ∈ V :=
  pairSep_mem (def_suitable P ha) (ctbl_mem nodes_mem) (ctbl_mem (promises_mem P ha))

/-- The set of tagged conditions. -/
def conditions (P : ForcingPoset V) (A : ZFSet.{u}) :=
  ZFSet.prod {tag P A} (states P A)

/-- The set of conditions belongs to the model. -/
theorem conditions_mem (P : ForcingPoset V) (ha : A ∈ V) : conditions P A ∈ V :=
  prod_mem (singleton_mem (tag_mem P ha)) (states_mem P ha)

/-- Membership in terms of the two countable parts. -/
theorem pack_mem (ha : A ∈ V) : pack P A a F ∈ conditions P A ↔ Condition P A a F := by
  rw [pack, conditions, ZFSet.pair_mem_prod, ZFSet.mem_singleton, and_iff_right rfl,
    states, pair_mem_sep, mem_ctbl nodes_mem, mem_ctbl (promises_mem P ha)]
  exact ⟨fun ⟨⟨h₁, h₂, h₃⟩, ⟨h₄, h₅, h₆⟩, h⟩ ↦ ⟨h, h₁, h₂, h₃, h₄, h₅, h₆⟩,
    fun h ↦ ⟨⟨h.marks, h.nodes, h.small⟩, ⟨h.family, h.promises, h.countable⟩,
      h.toSuitable⟩⟩

/-- Every condition has the indicated form. -/
theorem unpack (hp : p ∈ conditions P A) : ∃ a F, p = pack P A a F := by
  obtain ⟨t, ht, z, hz, rfl⟩ := ZFSet.mem_prod.mp hp
  obtain rfl := ZFSet.mem_singleton.mp ht
  obtain ⟨a, -, F, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨a, F, rfl⟩

/-- The empty condition is valid. -/
theorem initial (P : ForcingPoset V) (A : ZFSet.{u}) : Condition P A ∅ ∅ := by
  refine ⟨⟨?_, ?_, ?_, _, omega_mem_aleph1In, ?_, ?_⟩,
    empty_mem _, ZFSet.empty_subset _, isCountableIn_empty,
    empty_mem _, ZFSet.empty_subset _, isCountableIn_empty⟩ <;>
    exact fun _ h ↦ (ZFSet.notMem_empty _ h).elim

/-- The two parts can only grow in a stronger condition. -/
def Further (p q : ZFSet.{u}) :=
  ∃ z u, p = ZFSet.pair z u ∧ ∃ w v, q = ZFSet.pair w v ∧ CondLe u v

/-- The extension test uses only bounded quantification. -/
theorem pure_further (i j : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Further (ρ i) (ρ j) :=
  (PureDelta0.bex_pair i (PureDelta0.bex_pair (j + 2) (pureDelta0_condLe 2 0))).of_iff
    fun _ ↦ Iff.rfl

/-- Extension on packed conditions. -/
theorem further_iff : Further (pack P A a F) (pack P A b H) ↔ b ⊆ a ∧ H ⊆ F := by
  refine ⟨fun ⟨_, _, h, _, _, h', hh⟩ ↦ ?_, fun h ↦ ⟨_, _, rfl, _, _, rfl, condLe_pair.mpr h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  exact condLe_pair.mp hh

/-- Extension is transitive. -/
theorem Further.trans (h : Further p q) (h' : Further q r) : Further p r := by
  obtain ⟨z, u, rfl, w, v, rfl, h⟩ := h
  obtain ⟨_, _, e, _, _, rfl, h'⟩ := h'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  exact ⟨_, _, rfl, _, _, rfl, h.trans h'⟩

/-- The forcing adding simultaneous antichains while reserving room
for all recorded conditional promises. -/
def poset (P : ForcingPoset V) (ha : A ∈ V) : ForcingPoset V where
  P := conditions P A
  le := ZFSet.pairSep Further (conditions P A) (conditions P A)
  one := pack P A ∅ ∅
  P_mem := conditions_mem P ha
  le_mem := pairSep_mem (pure_further 0 1).toDefinablePred
    (conditions_mem P ha) (conditions_mem P ha)
  one_mem := trans (conditions_mem P ha) ((pack_mem ha).mpr (initial _ _))
  one_mem_P := (pack_mem ha).mpr (initial _ _)
  le_subset := Filling.pairSep_subset
  le_refl := by
    intro p hp
    obtain ⟨a, F, rfl⟩ := unpack hp
    exact pair_mem_sep.mpr ⟨hp, hp, further_iff.mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩⟩
  le_trans := by
    intro p q r h h'
    obtain ⟨hp, -, h₁⟩ := pair_mem_sep.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_sep.mp h'
    exact pair_mem_sep.mpr ⟨hp, hr, h₁.trans h₂⟩
  le_one := by
    intro p hp
    obtain ⟨a, F, rfl⟩ := unpack hp
    exact pair_mem_sep.mpr ⟨hp, (pack_mem ha).mpr (initial _ _),
      further_iff.mpr ⟨ZFSet.empty_subset _, ZFSet.empty_subset _⟩⟩

/-- The extension relation on conditions. -/
theorem poset_le {ha : A ∈ V} :
    (poset P ha).Le p q ↔ p ∈ conditions P A ∧ q ∈ conditions P A ∧ Further p q :=
  pair_mem_sep

/-- The extension relation in terms of the countable parts. -/
theorem pack_le {ha : A ∈ V} : (poset P ha).Le (pack P A a F) (pack P A b H) ↔
    Condition P A a F ∧ Condition P A b H ∧ b ⊆ a ∧ H ⊆ F := by
  rw [poset_le, pack_mem ha, pack_mem ha, further_iff]

end TopologyByExample.Forcing.CaptureMarks
