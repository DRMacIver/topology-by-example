/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Clubs
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Reflect

/-!
# Column thinning in intermediate models

Following the P-ideal argument of Eisworth, Nyikos and Shelah, *Gently
killing S-spaces*, a family of columns gives an ideal of countable sets.
Finiteness can be tested externally. Uncountability is tested by unboundedness
in the common first uncountable ordinal.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Columns

open TransitiveModel StageReflection CohenSymmetry

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ T B C : ZFSet.{u}}

/-- All columns of the relation on κ are bounded. -/
def Bounded (κ T : ZFSet.{u}) : Prop :=
  ∀ i ∈ κ, ∃ γ ∈ κ, ∀ j ∈ κ, ZFSet.pair i j ∈ T → j ∈ γ

/-- An unbounded subset of κ. -/
def Large (κ B : ZFSet.{u}) : Prop :=
  B ⊆ κ ∧ ∀ i ∈ κ, ∃ j ∈ B, i ∈ j

/-- Each column contains only finitely many members of this set. -/
def Avoid (κ T B : ZFSet.{u}) : Prop :=
  ∀ i ∈ κ, Set.Finite {j | j ∈ B ∧ ZFSet.pair i j ∈ T}

/-- Every unbounded set contains a countably infinite set almost disjoint from each column. -/
def Tall (V : Set ZFSet.{u}) (κ T : ZFSet.{u}) : Prop :=
  ∀ B ∈ V, Large κ B → ∃ C ∈ V, C ⊆ B ∧ IsCountableIn V C ∧
    Set.Infinite {j | j ∈ C} ∧ Avoid κ T C

/-- The column dichotomy in implication form. -/
def Dichotomy (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ T ∈ V, T ⊆ ZFSet.prod (aleph1In V) (aleph1In V) → Bounded (aleph1In V) T →
    Tall V (aleph1In V) T → ∃ B ∈ V, Large (aleph1In V) B ∧ Avoid (aleph1In V) T B

/-- Almost disjointness from the columns is a hereditary property. -/
theorem Avoid.subset (h : Avoid κ T B) (hs : C ⊆ B) : Avoid κ T C :=
  fun i hi ↦ (h i hi).subset fun _ hj ↦ ⟨hs hj.1, hj.2⟩

/-- It is also closed under finite unions. -/
theorem Avoid.union (hb : Avoid κ T B) (hc : Avoid κ T C) : Avoid κ T (B ∪ C) := by
  intro i hi
  refine ((hb i hi).union (hc i hi)).subset fun j hj ↦ ?_
  exact (ZFSet.mem_union.mp hj.1).imp (fun h ↦ ⟨h, hj.2⟩) (fun h ↦ ⟨h, hj.2⟩)

/-- For every model the external finite intersection test admits an internal definition. -/
theorem definable_avoid (hk : κ ∈ V) (ht : T ∈ V) :
    Definable1 V (Avoid κ T) := by
  have hd : Definable1 V fun B ↦ ∀ i ∈ κ, ∃ F ∈ V, IsFiniteIn V F ∧
      ∀ j ∈ B, ZFSet.pair i j ∈ T → j ∈ F := by
    zfdef [definable1_isFiniteIn (M := V)]
  refine hd.of_iff fun ρ hρ ↦ ⟨fun h i hi ↦ ?_, fun h i hi ↦ ?_⟩
  · obtain ⟨F, -, hf, hu⟩ := h i hi
    exact (IsFiniteIn.finite hf).subset fun j hj ↦ hu j hj.1 hj.2
  obtain ⟨F, hm, hf, he⟩ := exists_isFiniteIn_of_finite (M := V) (h i hi) fun _ hj ↦ trans (hρ 0) hj.1
  exact ⟨F, hm, hf, fun j hj hji ↦ (he _).mpr ⟨hj, hji⟩⟩

/-- A sequence of ordinals enumerates a specified set. -/
def Lists (x B : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc ZFSet.omega B x ∧ ∀ b ∈ B, ∃ n ∈ ZFSet.omega, ZFSet.pair n b ∈ x

/-- The set enumerated by a sequence is its range. -/
theorem Lists.range_eq {x : ZFSet.{u}} (h : Lists x B) : ran x = B := by
  ext b
  refine ⟨fun hb ↦ ?_, fun hb ↦ ?_⟩
  · obtain ⟨n, hn, rfl⟩ := value h.1 hb
    exact apply_mem_codomain h.1 hn
  obtain ⟨n, -, hn⟩ := h.2 b hb
  exact mem_ran.mpr ⟨n, hn⟩

/-- A countable nonempty subset of κ has a sequence code in the same model. -/
theorem lists_of_countable (hm : B ∈ V) (hc : IsCountableIn V B) {b : ZFSet.{u}}
    (hb : b ∈ B) : ∃ x ∈ V, Lists x B := by
  obtain ⟨x, hx, he⟩ := exists_funsIn_ran_eq_of_isCountableIn hm hm (fun _ h ↦ h) hc hb
  obtain ⟨hx', hf⟩ := (mem_funsIn omega_mem hm).mp hx
  refine ⟨x, hx', hf, fun i hi ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_ran.mp (he.symm ▸ hi)
  exact ⟨n, (ZFSet.pair_mem_prod.mp (hf.1 hn)).1, hn⟩

/-- The test on a pair of countable lists used to reflect tallness. -/
def Test (κ T x y : ZFSet.{u}) : Prop :=
  ran y ⊆ ran x ∧ Set.Infinite {j | j ∈ ran y} ∧ Avoid κ T (ran y) ∧
    Lists x (ran x) ∧ Lists y (ran y)

/-- The pair test is definable in every transitive model containing the parameters. -/
theorem definable_test (hk : κ ∈ V) (ht : T ∈ V) : Definable2 V (Test κ T) := by
  have ha := definable_avoid hk ht
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hd : Definable2 V fun x y ↦ ∃ B ∈ V, ∃ C ∈ V,
      (∀ i ∈ C, i ∈ B) ∧ ¬ IsFiniteIn V C ∧ Avoid κ T C ∧ Lists x B ∧ Lists y C := by
    unfold Lists
    zfdef [ha, definable1_isFiniteIn (M := V)]
  refine hd.of_iff fun ρ hρ ↦ ⟨?_, ?_⟩
  · rintro ⟨B, _, C, hc, hs, hf, ha', hx, hy⟩
    unfold Test
    rw [hx.range_eq, hy.range_eq]
    exact ⟨fun _ h ↦ hs _ h, fun h ↦ hf (isFiniteIn_of_finite hc h), ha', hx, hy⟩
  rintro ⟨hs, hf, ha', hx, hy⟩
  exact ⟨_, ran_mem (hρ 0), _, ran_mem (hρ 1), fun _ h ↦ hs h, fun h ↦ hf (IsFiniteIn.finite h),
    ha', hx, hy⟩

end TopologyByExample.Forcing.Columns
