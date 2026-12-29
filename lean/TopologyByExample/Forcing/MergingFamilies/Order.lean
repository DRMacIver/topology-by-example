/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Tables
public import TopologyByExample.Forcing.MergingFamilies.Lists

/-!
# Choosing point families for the tree iteration

The condition predicate and the assertion that a family is given by
points are uniform over the ground. The same holds of the requirement
that the family is closed under restriction to the rows of a prescribed
list of sets. Thus the maximum principle can choose the family whenever
one exists. It need not choose the tower witnessing its construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller Over

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A condition in the tree order over `H`, in any model containing `H` and `x`. -/
def Allowed (H x : ZFSet.{u}) : Prop :=
  x ⊆ ZFSet.omega ∧ ∃ o, IsCond H (rd (Finset ℕ) x) o

theorem allowed_iff {H x : ZFSet.{u}} (hH : Merging M H) (hx : x ∈ M) :
    Allowed H x ↔ x ∈ (poset hH).P := by
  change _ ↔ x ∈ conds M H
  simp [Allowed, conds, mem_powersetIn omega_mem, hx]

theorem over_allowed (i j : ℕ) : Over M fun _ ρ ↦ Allowed (ρ i) (ρ j) := by
  refine ((bounded (.subset (j + 1) 0)).spec omega_mem).and (ex_num ?_)
  have h : Over M fun _ ρ ↦
      de (Finset ℕ) (ρ 0) ∈ rd (Finset ℕ) (ρ (j + 1)) ∧
      (∀ s ∈ rd (Finset ℕ) (ρ (j + 1)), Ext (de (Finset ℕ) (ρ 0)) s) ∧
      ∀ s ∈ rd (Finset ℕ) (ρ (j + 1)),
        st (Steps (rd (Finset ℕ) (ρ (j + 1))) s) ∈ ρ (i + 1) := by
    refine (Number.mem (.var 0) _).and ((all_num ?_).and (all_num ?_))
    · exact (Number.mem (.var 0) _).imp (Number.ext (.var 1) (.var 0))
    · refine (Number.mem (.var 0) _).imp (Collection.st_mem ?_ _)
      exact (Number.finNonempty (.var 0)).and ((Number.below (.var 1) (.var 0)).and
        (Number.mem (.union (.var 1) (.var 0)) _))
  exact h.of_iff fun _ _ _ _ _ ↦
    ⟨fun ⟨h, e, s⟩ ↦ ⟨h, e, s⟩, fun h ↦ ⟨h.stem, h.ext, h.steps⟩⟩

theorem over_nearAll {Z : (ℕ → ZFSet.{u}) → Set ((ℕ × ℕ) × ℕ)}
    {C : (ℕ → ZFSet.{u}) → Set (Finset ℕ)} (hZ : Collection M Z) (hC : Collection M C) :
    Over M fun _ ρ ↦ NearAll (Z ρ) (C ρ) := by
  refine all_num (all_num (ex_num (Over.and hC.shift.shift
    ((Number.finNonempty (.var 0)).and (all_num ?_)))))
  exact (Number.finMem (.var 0) (.var 1)).imp (hZ.shift.shift.shift.shift.mem
    (.prodMk (.prodMk (.var 3) (.var 2)) (.var 0)))

theorem over_pointSeq (i : ℕ) :
    Over M fun _ ρ ↦ IsPointSeq (rd ((ℕ × ℕ) × ℕ) (ρ i)) := by
  have ha : Over M fun _ ρ ↦ ∀ j n m a : ℕ, n ≤ m →
      ((j, m), a) ∈ rd ((ℕ × ℕ) × ℕ) (ρ i) → ((j, n), a) ∈ rd ((ℕ × ℕ) × ℕ) (ρ i) :=
    all_num (all_num (all_num (all_num ((Number.le (.var 2) (.var 1)).imp
      ((Number.mem (.prodMk (.prodMk (.var 3) (.var 1)) (.var 0)) _).imp
        (Number.mem (.prodMk (.prodMk (.var 3) (.var 2)) (.var 0)) _))))))
  have hf : Over M fun _ ρ ↦ ∀ j m : ℕ, ∃ n, ∀ a,
      ((j, n), a) ∈ rd ((ℕ × ℕ) × ℕ) (ρ i) → m ≤ a :=
    all_num (all_num (ex_num (all_num ((Number.mem
      (.prodMk (.prodMk (.var 3) (.var 1)) (.var 0)) _).imp (Number.le (.var 2) (.var 0))))))
  exact (ha.and hf).of_iff fun _ _ _ _ _ ↦
    ⟨fun ⟨a, f⟩ ↦ ⟨a, f⟩, fun h ↦ ⟨h.anti, h.far⟩⟩

private theorem over_section (i j : ℕ) :
    Collection M fun ρ ↦ {u : Finset ℕ | (de ℕ (ρ i), u) ∈ rd (ℕ × Finset ℕ) (ρ j)} :=
  Number.mem (.prodMk (.var (i + 1)) (.var 0)) (j + 1)

theorem over_hasPoints (i : ℕ) : Over M fun V ρ ↦ HasPoints V (ρ i) := by
  have htop : Over M fun _ ρ ↦ st {u : Finset ℕ | u.Nonempty} ∈ ρ i :=
Collection.st_mem (S := fun _ ↦ {u : Finset ℕ | u.Nonempty}) (Number.finNonempty (.var 0)) _
  have hsplit : Over M fun V ρ ↦ ∀ B : Set (Finset ℕ), Real V B →
      ∀ C, Real V C → st (B ∪ C) ∈ ρ i → st B ∈ ρ i ∨ st C ∈ ρ i :=
    all_set (all_set ((Collection.st_mem (.union (.var 1) (.var 0)) _).imp
      ((Collection.st_mem (.var 1) _).or (Collection.st_mem (.var 0) _))))
  have hpoints : Over M fun V ρ ↦ ∀ R : Set (ℕ × Finset ℕ), Real V R →
      (∀ k, st {u | (k, u) ∈ R} ∈ ρ i) →
      ∃ Z, Real V Z ∧ IsPointSeq Z ∧ (∀ k, NearAll Z {u | (k, u) ∈ R}) ∧
        ∀ C, Real V C → NearAll Z C → st C ∈ ρ i :=
    all_set ((all_num ((over_section 0 1).st_mem _)).imp (ex_set ((over_pointSeq 0).and
      ((all_num (over_nearAll (.var 1) (over_section 0 2))).and
        (all_set ((over_nearAll (.var 1) (.var 0)).imp (Collection.st_mem (.var 0) _)))))))
  exact (htop.and (hsplit.and hpoints)).of_iff fun _ _ _ _ hρ ↦
    ⟨fun ⟨ht, hs, hp⟩ ↦ ⟨hρ i, ht, fun {_ _} hb hc ↦ hs _ hb _ hc, hp⟩,
      fun h ↦ ⟨h.top, fun _ hb _ ↦ h.split hb, @h.points⟩⟩

/-- Restricting to any neighbourhood of any listed closed set preserves membership. -/
def Respects (o v H : ZFSet.{u}) : Prop :=
  ∀ a ∈ o, ∀ n, ∀ C : Set (Finset ℕ), st C ∈ H →
    st {u ∈ C | ∀ c ∈ u, (n, c) ∈ traceOf v a} ∈ H

theorem over_respects (i j k : ℕ) :
    Over M fun _ ρ ↦ Respects (ρ i) (ρ j) (ρ k) := by
  have h : Over M fun V ρ ↦ ∀ a ∈ V, a ∈ ρ i → ∀ n, ∀ C : Set (Finset ℕ), Real V C →
      st C ∈ ρ k → st {u ∈ C | ∀ c ∈ u, (n, c) ∈ traceOf (ρ j) a} ∈ ρ k := by
    refine Over.all (P := fun V ρ ↦ ρ 0 ∈ ρ (i + 1) → ∀ n, ∀ C : Set (Finset ℕ), Real V C →
      st C ∈ ρ (k + 1) →
        st {u ∈ C | ∀ c ∈ u, (n, c) ∈ traceOf (ρ (j + 1)) (ρ 0)} ∈ ρ (k + 1))
      ((bounded (.mem 0 (i + 1))).imp (all_num (all_set
      ((Collection.st_mem (.var 0) _).imp (Collection.st_mem ?_ _)))))
    exact (Number.mem (.var 0) 1).and (all_num ((Number.finMem (.var 0) (.var 1)).imp
      (Number.pair_mem (.prodMk (.var 3) (.var 0)) 4 (j + 5))))
  exact h.of_iff fun _ _ _ _ hρ ↦
    ⟨fun h a ha n C hC ↦ h a (trans (hρ i) ha) ha n C (trans (hρ k) hC) hC,
      fun h a _ ha n C _ ↦ h a ha n C⟩

/-- Pick a family given by points. Require it to respect the list if possible. -/
def Selected (N : Set ZFSet.{u}) (o v H : ZFSet.{u}) : Prop :=
  HasPoints N H ∧ ((∃ J ∈ N, HasPoints N J ∧ Respects o v J) → Respects o v H)

theorem over_selected : Over M fun V ρ ↦ Selected V (ρ 1) (ρ 2) (ρ 0) :=
  (over_hasPoints 0).and
    (((over_hasPoints 0).and (over_respects 2 3 0)).ex.imp (over_respects 1 2 0))

/-- A default point family, with the same cofinite filter at every point. -/
theorem exists_hasPoints : ∃ H, HasPoints M H := by
  let Z : Set ((ℕ × ℕ) × ℕ) := {z | z.1.2 ≤ z.2}
  let H := ZFSet.sep (fun x ↦ NearAll Z (rd (Finset ℕ) x)) (powersetIn M ZFSet.omega)
  have hZ : Real M Z := STerm.real (.setOf (Term.le (.snd (.fst (.ofDef (.var 0))))
    (.snd (.ofDef (.var 0)))))
  have hm : H ∈ M := by
    refine sep_mem_of_definable ?_ (powersetIn_mem omega_mem)
    simpa [Definable1] using ((over_nearAll (M := M) (.var 0) (.var 1)).spec hZ).definable
      Set.Subset.rfl
  have mem (C : Set (Finset ℕ)) : st C ∈ H ↔ Real M C ∧ NearAll Z C := by
    simp [H, mem_powersetIn omega_mem, st_subset, Real]
  have hz : IsPointSeq Z :=
    ⟨fun _ _ _ _ h h' ↦ h.trans h', fun _ m ↦ ⟨m, fun _ h ↦ h⟩⟩
  refine ⟨H, hm, (mem _).mpr ⟨STerm.real (.setOf (Term.finNonempty (.ofDef (.var 0)))), ?_⟩,
    ?_, ?_⟩
  · intro j i
    exact ⟨{i}, Finset.singleton_nonempty _, Finset.singleton_nonempty _,
      fun a ha ↦ le_of_eq (Finset.mem_singleton.mp ha).symm⟩
  · intro B C hb hc h
    rw [mem, and_iff_right hb, mem, and_iff_right hc]
    by_cases hB : NearAll Z B
    · exact .inl hB
    right
    unfold NearAll at hB
    push Not at hB
    obtain ⟨j, n, hB⟩ := hB
    intro l m
    obtain ⟨u, hu, hn, h⟩ := ((mem _).mp h).2 l (max n m)
    have huC : u ∈ C := hu.resolve_left fun hb ↦ by
      obtain ⟨a, ha, ha'⟩ := hB u hb hn
      exact ha' ((le_max_left n m).trans (h a ha))
    exact ⟨u, huC, hn, fun a ha ↦ (le_max_right n m).trans (h a ha)⟩
  · exact fun {_} _ h ↦ ⟨Z, hZ, hz, fun k ↦ ((mem _).mp (h k)).2,
      fun _ hc h ↦ (mem _).mpr ⟨hc, h⟩⟩

theorem exists_selected (o v : ZFSet.{u}) : ∃ H ∈ M, Selected M o v H := by
  by_cases h : ∃ H ∈ M, HasPoints M H ∧ Respects o v H
  · obtain ⟨H, hm, hp, hr⟩ := h
    exact ⟨H, hm, hp, fun _ ↦ hr⟩
  · obtain ⟨H, hp⟩ := exists_hasPoints (M := M)
    exact ⟨H, hp.mem, hp, fun hh ↦ (h hh).elim⟩

end TopologyByExample.Forcing.MergeTree
