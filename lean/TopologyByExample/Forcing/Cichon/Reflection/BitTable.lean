/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Charts
public import TopologyByExample.Forcing.Cichon.Reflection.Problems
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Satisfaction.CodedFormulas

/-!
# A chart for membership tests on countably many objects

Given a table of objects and distinct assigned indices, a real can
encode an arbitrary internal set as far as these tests are concerned.
A nonzero entry means that the corresponding object belongs to the set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection.BitTable

universe u

open ZFSet

/-- Link each tested point with its designated entry. -/
def table {ι : Type} (e : ι → ZFSet.{u}) (i : ι → ℕ) : ZFSet.{u} :=
  range fun j => pair (e j) (zfNat (i j))

/-- The set d agrees with the nonzero bits of the function f on T. -/
def Matches (T f d : ZFSet.{u}) : Prop :=
  ∀ z ∈ dom T, ∀ k ∈ omega, pair z k ∈ T → (z ∈ d ↔ pair k ∅ ∉ f)

variable {ι : Type} {e : ι → ZFSet.{u}} {i : ι → ℕ}
variable {N : Set ZFSet.{u}} [TransitiveModel N] {T f d : ZFSet.{u}}

theorem fixed [Countable ι] (he : ∀ j, Fixed (e j)) (i : ι → ℕ) :
    Fixed (table e i) :=
  Fixed.range fun _ => (he _).pair (Fixed.nat _)

theorem lookup {z k : ZFSet.{u}} :
    pair z k ∈ table e i ↔ ∃ j, e j = z ∧ zfNat (i j) = k := by
  rw [table, mem_range]
  exact exists_congr fun _ => pair_inj

theorem Matches.read {x : ℕ → ℕ} (h : Matches (table e i) f d) (hx : ReadsReal f x) (j : ι) :
    e j ∈ d ↔ x (i j) ≠ 0 := by
  have hm : pair (e j) (zfNat (i j)) ∈ table e i := lookup.mpr ⟨j, rfl, rfl⟩
  exact (h _ (mem_dom.mpr ⟨_, hm⟩) _ (zfNat_mem_omega _) hm).trans (not_congr (hx _ 0))

theorem definable (ht : T ∈ N) : Definable2 N (Matches T) := by
  have h := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hz := TransitiveModel.empty_mem N
  have hp : DefinablePred N (fun ρ => pair (ρ 0) ∅ ∈ ρ 2) :=
    ((Delta0Pred.pair_mem h hn 1 0 3).spec hz).toDefinable
  exact DefinablePred.ball_const h (dom_mem ht) (DefinablePred.ball_const h
    TransitiveModel.omega_mem ((Delta0Pred.pair_mem_const h hn ht 1 0).toDefinable.imp
      ((DefinablePred.mem hn 1 3).iff hp.not)))

theorem total (ht : table e i ∈ N) (he : Function.Injective e)
    (hf : f ∈ omegaFunsIn N) : ∃ d ∈ N, Matches (table e i) f d := by
  let T := table e i
  let Q (z : ZFSet.{u}) := ∃ k ∈ omega, pair z k ∈ T ∧ pair k ∅ ∉ f
  have h := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hz := TransitiveModel.empty_mem N
  have hq : Definable1 N Q :=
    DefinablePred.bex_const h TransitiveModel.omega_mem
      ((Delta0Pred.pair_mem_const h hn ht 1 0).toDefinable.and
        ((Delta0Pred.pair_mem_const h hn (mem_omegaFunsIn.mp hf).1 1 0).spec hz).not.toDefinable)
  refine ⟨_, TransitiveModel.sep_mem_of_definable hq (dom_mem ht), fun z hz k hk hzk => ?_⟩
  rw [mem_sep, and_iff_right hz]
  constructor
  · rintro ⟨l, _, hzl, hl⟩
    obtain ⟨a, ha, rfl⟩ := lookup.mp hzk
    obtain ⟨b, hb, rfl⟩ := lookup.mp hzl
    exact he (hb.trans ha.symm) ▸ hl
  · exact fun h => ⟨k, hk, hzk, h⟩

theorem onto (ht : table e i ∈ N) (hi : Function.Injective i)
    (hd : d ∈ N) : ∃ f ∈ omegaFunsIn N, Matches (table e i) f d := by
  let Q (k : ZFSet.{u}) := ∃ z ∈ d, pair z k ∈ table e i
  let P (k l : ZFSet.{u}) := Q k ↔ l ≠ ∅
  have h := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hp : Definable2 N P :=
    (DefinablePred.bex_const h hd (Delta0Pred.pair_mem_const h hn ht 0 1).toDefinable).iff
      ((Delta0Pred.isEmpty h hn 1).not.toDefinable)
  have he (k : ZFSet.{u}) (_ : k ∈ omega) : ∃ l ∈ omega, P k l := by
    by_cases hk : Q k
    · exact ⟨_, zfNat_mem_omega 1, iff_of_true hk (zfNat_ne_of_ne (Nat.one_ne_zero))⟩
    · exact ⟨_, zfNat_mem_omega 0, iff_of_false hk (fun h => h rfl)⟩
  obtain ⟨f, hf, hF, hh⟩ := exists_selector_of_definable TransitiveModel.omega_mem
    TransitiveModel.omega_mem hp he
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hf, hF⟩, fun z _ k hk hzk => ?_⟩
  have heq : ¬ pair k ∅ ∈ f ↔ apply f k ≠ ∅ := by
    apply not_congr
    have ha := pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hk)
    exact ⟨apply_eq_of_mem (isFunction_of_isFunc hF), fun h => h ▸ ha⟩
  rw [heq, ← show Q k ↔ apply f k ≠ ∅ from hh k hk]
  refine ⟨fun hz => ⟨z, hz, hzk⟩, ?_⟩
  rintro ⟨y, hy, hyk⟩
  obtain ⟨a, rfl, ha⟩ := lookup.mp hzk
  obtain ⟨b, rfl, hb⟩ := lookup.mp hyk
  exact hi (zfNat_injective (hb.trans ha.symm)) ▸ hy

/-- Any set of the model is eligible. Membership outside the designated
countable set of objects has no bearing on the test. -/
theorem coordinates (ht : table e i ∈ N) (he : Function.Injective e)
    (hi : Function.Injective i) :
    Coordinates N (fun _ => True) (Matches (table e i)) :=
  ⟨definable ht, fun _ _ _ _ _ => trivial, fun _ hf => total ht he hf,
    fun _ hd _ => onto ht hi hd⟩

end TopologyByExample.Forcing.Reflection.BitTable
