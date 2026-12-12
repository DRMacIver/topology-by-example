/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.CountableInter
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower

/-!
# Cardinalities below every measurable cardinal

We use the countably complete ultrafilter characterization and prove closure under
function spaces and dependent products.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Cardinal
open scoped Ordinal

namespace TopologyByExample

/-- Every countably complete ultrafilter is principal. -/
class BelowMeasurable (X : Type*) : Prop where
  /-- A singleton belongs to the ultrafilter. -/
  out : ∀ u : Ultrafilter X, CountableInterFilter (u : Filter X) → ∃ x, {x} ∈ u

namespace BelowMeasurable

variable {X Y : Type*}

/-- Every map to a small set is constant on a member of a countably complete ultrafilter. -/
theorem fiber (u : Ultrafilter X) (hu : CountableInterFilter (u : Filter X))
    (h : BelowMeasurable Y) (f : X → Y) : ∃ y, {x | f x = y} ∈ u := by
  have hm : CountableInterFilter (u.map f : Filter Y) :=
    inferInstanceAs (CountableInterFilter (Filter.map f (u : Filter X)))
  obtain ⟨y, hy⟩ := h.out _ hm
  exact ⟨y, Ultrafilter.mem_map.mp hy⟩

/-- The condition passes to smaller sets. -/
theorem of_injective {f : X → Y} (hf : Function.Injective f) (h : BelowMeasurable Y) :
    BelowMeasurable X := by
  constructor
  intro u hu
  obtain ⟨y, hy⟩ := fiber u hu h f
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (show {x | f x = y} ∈ (u : Filter X) from hy)
  exact ⟨x, mem_of_superset hy fun z hz ↦ hf ((show f z = y from hz).trans
    (show f x = y from hx).symm)⟩

/-- The underlying set is transported by a bijection. -/
theorem congr [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    BelowMeasurable X ↔ BelowMeasurable Y :=
  ⟨of_injective e.symm.injective, of_injective e.injective⟩

/-- The intersection of all singleton complements would be empty. -/
theorem of_countable [Countable X] : BelowMeasurable X := by
  constructor
  intro u hu
  by_contra! hn
  have he : (⋂ x : X, ({x} : Set X)ᶜ) ∈ (u : Filter X) :=
    countable_iInter_mem.mpr fun x ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hn x)
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem he
  exact (mem_iInter.mp hx x) rfl

/-- If a function differs from the coordinatewise limit, select a coordinate of
disagreement. The selected coordinate must itself be constant on a large set. -/
theorem pi {ι : Type*} {A : ι → Type*} (hi : BelowMeasurable ι)
    (ha : ∀ i, BelowMeasurable (A i)) : BelowMeasurable (∀ i, A i) := by
  classical
  constructor
  intro u hu
  choose f hf using fun i ↦ fiber u hu (ha i) (fun g : ∀ j, A j ↦ g i)
  refine ⟨f, ?_⟩
  rcases isEmpty_or_nonempty ι with h | h
  · have he : ({f} : Set (∀ i, A i)) = Set.univ :=
      eq_univ_of_forall fun g ↦ funext fun i ↦ isEmptyElim i
    rw [he]
    exact Filter.univ_mem
  have hd (g : ∀ i, A i) : ∃ i, g i = f i → g = f := by
    by_cases hh : g = f
    · exact ⟨h.some, fun _ ↦ hh⟩
    · by_contra! he
      exact hh (funext fun i ↦ (he i).1)
  choose d hd' using hd
  obtain ⟨i, hdi⟩ := fiber u hu hi d
  refine mem_of_superset (inter_mem hdi (hf i)) fun g hg ↦ hd' g ?_
  rw [show d g = i from hg.1]
  exact hg.2

/-- The power set is a space of functions into propositions. -/
theorem powerset (h : BelowMeasurable X) : BelowMeasurable (Set X) :=
  of_injective (f := fun s : Set X ↦ fun x ↦ x ∈ s) (fun _ _ he ↦
    Set.ext fun x ↦ Iff.of_eq (congrFun he x)) (pi (A := fun _ ↦ Prop) h fun _ ↦ of_countable)

universe u

/-- A cardinal bound transports the property downwards. -/
theorem of_le {A B : Type u} (hab : #A ≤ #B) (h : BelowMeasurable B) :
    BelowMeasurable A := by
  obtain ⟨e⟩ : Nonempty (A ↪ B) := lift_mk_le.{0}.mp (lift_le.mpr hab)
  exact of_injective e.injective h

/-- A free ultrafilter closed under intersections of fewer than the cardinality
of its uncountable underlying set witnesses measurability. -/
def MeasurableSize (A : Type u) : Prop :=
  ℵ₀ < #A ∧ ∃ v : Ultrafilter A, (∀ x, {x} ∉ v) ∧
    ∀ (I : Type u), #I < #A → ∀ S : I → Set A, (∀ i, S i ∈ v) → (⋂ i, S i) ∈ v

/-- A least counterexample carries an ultrafilter complete up to its cardinality. -/
theorem iff_no_measurable_subset {A : Type u} :
    BelowMeasurable A ↔ ∀ s : Set A, ¬MeasurableSize s := by
  classical
  constructor
  · rintro h s ⟨hs, v, hv, hi⟩
    have hc : CountableInterFilter (v : Filter s) := by
      constructor
      intro S hS hmem
      rw [sInter_eq_iInter]
      exact hi S (lt_of_le_of_lt (le_aleph0_iff_set_countable.mpr hS) hs)
        Subtype.val (fun i ↦ hmem i i.property)
    obtain ⟨x, hx⟩ := (of_injective Subtype.val_injective h).out v hc
    exact hv x hx
  intro h
  by_contra hn
  let T := {c : Cardinal.{u} | ∃ s : Set A, #s = c ∧ ¬BelowMeasurable s}
  have ht : T.Nonempty := ⟨_, univ, rfl, fun hu ↦
    hn (of_injective (Equiv.Set.univ A).symm.injective hu)⟩
  obtain ⟨s, hs, hbad⟩ := (csInf_mem ht : sInf T ∈ T)
  apply h s
  refine ⟨lt_of_not_ge fun hc ↦ hbad (by
    have : Countable s := mk_le_aleph0_iff.mp hc
    exact of_countable), ?_⟩
  have hex : ∃ v : Ultrafilter s, CountableInterFilter (v : Filter s) ∧ ∀ x, {x} ∉ v := by
    by_contra! he
    exact hbad ⟨he⟩
  obtain ⟨v, hv, hfree⟩ := hex
  refine ⟨v, hfree, ?_⟩
  intro I hi S hS
  have small : BelowMeasurable I := by
    obtain ⟨e⟩ : Nonempty (I ↪ s) := lift_mk_le.{0}.mp (lift_le.mpr hi.le)
    let f : I → A := fun i ↦ e i
    have hf : Function.Injective f := Subtype.val_injective.comp e.injective
    apply of_injective (f := rangeFactorization f)
      (fun _ _ he ↦ hf (congrArg (Subtype.val (p := (· ∈ range f))) he))
    by_contra hb
    exact (not_le_of_gt ((show #(range f) ≤ #I from mk_range_le).trans_lt hi))
      (hs.le.trans (csInf_le' ⟨range f, rfl, hb⟩))
  rcases isEmpty_or_nonempty I with hI | hI
  · rw [iInter_of_empty]
    exact Filter.univ_mem
  have hd (x : s) : ∃ i, x ∈ S i → x ∈ ⋂ j, S j := by
    by_contra! hx
    exact (hx hI.some).2 (mem_iInter.mpr fun i ↦ (hx i).1)
  choose d hd' using hd
  obtain ⟨i, hdi⟩ := fiber v hv small d
  refine mem_of_superset (inter_mem hdi (hS i)) fun x hx ↦ hd' x ?_
  rw [show d x = i from hx.1]
  exact hx.2

/-- Every set of size at most two to the continuum is small. -/
theorem two_continuum (h : #X ≤ 2 ^ 𝔠) : BelowMeasurable X := by
  have he : Nonempty (X ↪ Set (Set ℕ)) := by
    rw [← lift_mk_le', lift_uzero, mk_set, mk_set, mk_nat]
    simpa only [lift_power, lift_ofNat, lift_aleph0, continuum] using h
  exact of_injective he.some.injective (powerset (powerset of_countable))

/-- The next power set also remains below every measurable cardinal. -/
theorem double_power {A : Type} (h : #A = 2 ^ ((2 : Cardinal) ^ 𝔠)) : BelowMeasurable A := by
  apply of_le (B := Set (Set (Set ℕ))) _ (powerset (powerset (powerset of_countable)))
  simp [h]

/-- Bing's example is a double power set of the reals. -/
theorem bing : BelowMeasurable BingExampleG.Space := double_power BingExampleG.cardinality

/-- The same bound applies to the supercontinuum power of the naturals. -/
theorem naturals : BelowMeasurable NaturalsSupercontinuumPower :=
  double_power NaturalsSupercontinuumPower.cardinality

/-- The finite alephs are bounded by finite iterates of the power set operation. -/
theorem finite_aleph (n : ℕ) {A : Type} (h : #A ≤ aleph n) : BelowMeasurable A := by
  induction n generalizing A with
  | zero =>
    have hc : Countable A := mk_le_aleph0_iff.mp (by simpa using h)
    exact of_countable
  | succ n ih =>
    let B := (aleph.{0} n).out
    have hb : #B = aleph n := mk_out _
    apply of_le (B := Set B) _ (powerset (ih hb.le))
    rw [mk_set, hb]
    apply h.trans
    rw [Nat.cast_succ, ← succ_aleph]
    exact Order.succ_le_of_lt (cantor _)

/-- Rudin's space lies in the product of the bounded ordinal coordinates. -/
theorem rudin : BelowMeasurable RudinDowker.Space := by
  refine of_injective (Y := RudinDowker.Ambient) (fun x y h ↦ RudinDowker.Space.ext h)
    (pi of_countable fun n ↦ finite_aleph (n + 1) ?_)
  rw [RudinDowker.cardinal_coordinate, Nat.cast_add, Nat.cast_one]

/-- The realcompactification has the same cardinality. -/
theorem rudin_real : BelowMeasurable RudinRealcompactification.Space :=
  of_le RudinRealcompactification.cardinality_eq_original.le rudin

end BelowMeasurable

end TopologyByExample
