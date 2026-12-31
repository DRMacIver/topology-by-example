/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Common
public import TopologyByExample.Forcing.FarRelationRows.Components

/-!
# Systems with weighted hits

A mass is a finite multiset of countable ordinals. We code it by a nonempty finite set of pairs
of an ordinal and a natural number. The weights are the relative frequencies of the first
coordinates. A family of masses is unbounded if for each finite union of basic neighbourhoods
some mass has support entirely outside that union. For weighted hits, fix any unbounded
family in the model and any positive tolerance. At every sufficiently late point each basic
neighbourhood must carry all but that tolerance of the weight of some member of the family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit TreePoset FarRelationRows

/-- The nonempty finite multisets of countable ordinals, with repetitions tagged by integers. -/
def masses (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (fun F ↦ ∃ z ∈ F, z = z) (finSubsetsIn V (ZFSet.prod (aleph1In V) ZFSet.omega))

/-- The points with positive weight. -/
def support (F : ZFSet.{u}) : ZFSet.{u} := dom F

/-- The number of entries, counting repetitions. -/
def count (F : ZFSet.{u}) : ℕ := {z | z ∈ F}.ncard

/-- Retain the entries whose first coordinates satisfy the given predicate. -/
def portion (F : ZFSet.{u}) (P : ZFSet.{u} → Prop) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ P (fst z)) F

/-- The fraction of entries outside the set is at most `1 / (k + 1)`. -/
def Heavy (k : ℕ) (F E : ZFSet.{u}) : Prop :=
  {z | z ∈ F}.Finite ∧ (k + 1) * count (portion F (· ∉ E)) ≤ count F

/-- The fraction of entries covered by the code is at most `1 / j`. -/
def Light (V : Set ZFSet.{u}) [TransitiveModel V] (j : ℕ) (T c F : ZFSet.{u}) : Prop :=
  {z | z ∈ F}.Finite ∧ j * count (portion F (Cov V T c)) ≤ count F

/-- The mass has a heavy subset in a given neighbourhood. -/
def WNear (V : Set ZFSet.{u}) [TransitiveModel V] (k : ℕ) (T x n F : ZFSet.{u}) : Prop :=
  ∃ E ∈ finSets V, Heavy k F E ∧ Near T x n E

/-- The supports escape every compact test. -/
def WUnbdd (V : Set ZFSet.{u}) [TransitiveModel V] (T Y : ZFSet.{u}) : Prop :=
  ∀ c ∈ codes V, ∃ F ∈ Y, Miss V T c (support F)

/-- At each sufficiently late point every basic neighbourhood is heavy for some mass. -/
def WHasLimits (V : Set ZFSet.{u}) [TransitiveModel V] (k : ℕ) (T Y : ZFSet.{u}) : Prop :=
  ∃ β ∈ aleph1In V, ∀ a ∈ aleph1In V, β ∈ a → ∀ n ∈ ZFSet.omega.{u},
    ∃ F ∈ Y, WNear V k T a n F

/-- The system has weighted hits in the model. -/
def IsWeightedIn (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : Prop :=
  ∀ k : ℕ, ∀ Y ∈ V, Y ⊆ masses V → WUnbdd V T Y → WHasLimits V k T Y

variable {V : Set ZFSet.{u}} [TransitiveModel V] {F E T x y n j z : ZFSet.{u}} {k : ℕ}

theorem masses_mem : masses V ∈ V :=
  sep_mem_of_definable (by zfdef) (finSubsetsIn_mem (prod_mem aleph1In_mem omega_mem))

theorem mem_masses : F ∈ masses V ↔ F ⊆ ZFSet.prod (aleph1In V) ZFSet.omega ∧
    {z | z ∈ F}.Finite ∧ ∃ z, z ∈ F := by
  rw [masses, ZFSet.mem_sep, mem_finSubsetsIn_iff (prod_mem aleph1In_mem omega_mem)]
  simp [and_assoc]

theorem support_mem (hF : F ∈ masses V) : support F ∈ finSets V := by
  obtain ⟨hs, hf, -⟩ := mem_masses.mp hF
  refine mem_finSets.mpr ⟨fun x hx ↦ ?_, finite_dom hf⟩
  obtain ⟨t, ht⟩ := mem_dom.mp hx
  exact (ZFSet.pair_mem_prod.mp (hs ht)).1

theorem support_fst (hF : F ∈ masses V) (hz : z ∈ F) : fst z ∈ support F := by
  obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp ((mem_masses.mp hF).1 hz)
  rw [fst_pair]
  exact mem_dom.mpr ⟨b, hz⟩

theorem mem_portion {P : ZFSet.{u} → Prop} : z ∈ portion F P ↔ z ∈ F ∧ P (fst z) :=
  ZFSet.mem_sep

theorem finite_portion (hF : {z | z ∈ F}.Finite) (P : ZFSet.{u} → Prop) :
    {z | z ∈ portion F P}.Finite := hF.subset fun _ h ↦ (mem_portion.mp h).1

theorem count_mono (hF : {z | z ∈ F}.Finite) (h : E ⊆ F) : count E ≤ count F :=
  Set.ncard_le_ncard (fun _ hx ↦ h hx) hF

theorem WNear.wide (h : WNear V k T x n F)
    (hsub : ∀ z ∈ aleph1In V, Nb T x n z → Nb T y j z) : WNear V k T y j F := by
  obtain ⟨E, hE, he, hn⟩ := h
  exact ⟨E, hE, he, fun z hz ↦ hsub z ((mem_finSets.mp hE).1 hz) (hn z hz)⟩

end TopologyByExample.Forcing.SubOstaszewski.Weighted
