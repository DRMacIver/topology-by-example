/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Apex
public import TopologyByExample.Theorems.Transversal.CountableTests
public import TopologyByExample.Theorems.Transversal.Paths.Cones
public import TopologyByExample.Theorems.Transversal.Slice.Induced
import all TopologyByExample.Theorems.Transversal.Paths.Basic

/-!
# Two almost discrete spaces on the grid of words and heights

Avoiding a cone and satisfying a height bound in a cone can both
be tested by decreasing sequences of sets with empty intersection.
The first space needs only countably many such tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Paths

open CardinalCharacteristics

open ScaleSets

/-- The distinguished point is the empty word at height zero. -/
def origin : D := (word (fun _ ↦ false) 0, 0)

/-- The first space tests the paths of finite support. -/
@[instance_reducible] def first : TopologicalSpace D :=
  Apex.top origin Confined

/-- The second space tests all paths of infinite support. -/
@[instance_reducible] def second (f : BoundingIndex → ℕ → ℕ) : TopologicalSpace D :=
  Apex.top origin (Bounded f)

variable {f : BoundingIndex → ℕ → ℕ} {A : Set D}

theorem fibre_infinite (p : Word) : (fibre p).Infinite :=
  (infinite_range_of_injective (f := fun n : ℕ ↦ (p, n))
    fun _ _ h ↦ congrArg Prod.snd h).mono (by rintro _ ⟨n, rfl⟩; exact rfl)

private theorem avoids_fibre (p : Word) (S : Set Path) : Avoids S (fibre p) := by
  intro z _
  refine ⟨p.1 + 1, disjoint_left.mpr fun d hd h ↦ ?_⟩
  exact Nat.not_succ_le_self _ (show p.1 + 1 ≤ p.1 by
    simpa only [show d.1 = p from hd] using h.1)

theorem confined_fibre (p : Word) : Confined (fibre p) := avoids_fibre p _

theorem bounded_fibre (p : Word) : Bounded f (fibre p) := by
  refine ⟨avoids_fibre p _, fun i ↦ ?_⟩
  obtain ⟨k, hk⟩ := avoids_fibre p univ (code f i) (mem_univ _)
  exact ⟨k, fun _ hd h ↦ (disjoint_left.mp hk hd h).elim⟩

private theorem avoids_of_converges {P : Set D → Prop} {S : Set Path}
    (ha : @Converges D (Apex.top origin P) origin A) (hp : ∀ B, P B → Avoids S B) :
    Avoids S A := by
  intro z hz
  exact Apex.misses origin P ha (cone z) (cone_anti z)
    (fun d ↦ ⟨d.1.1 + 1, fun h ↦ Nat.not_succ_le_self _ h.1⟩)
    (fun B hb ↦ hp B hb z hz)

theorem first_iff : @Converges D first origin A ↔ Confined A :=
  ⟨fun ha ↦ avoids_of_converges (P := Confined) ha (fun _ h ↦ h),
    Apex.converges origin Confined⟩

theorem second_iff : @Converges D (second f) origin A ↔ Bounded f A := by
  refine ⟨fun ha ↦ ⟨avoids_of_converges (P := Bounded f) ha (fun _ h ↦ h.1),
    fun i ↦ ?_⟩, Apex.converges origin (Bounded f)⟩
  let E (n : ℕ) := cone (code f i) n ∩ {d | f i d.1.1 < d.2}
  obtain ⟨n, hn⟩ := Apex.misses origin (Bounded f) ha E
    (fun _ _ h _ hd ↦ ⟨cone_anti _ h hd.1, hd.2⟩)
    (fun d ↦ ⟨d.1.1 + 1, fun h ↦ Nat.not_succ_le_self _ h.1.1⟩)
    (fun B hb ↦ by
      obtain ⟨k, hk⟩ := hb.2 i
      exact ⟨k, disjoint_left.mpr fun d hd h ↦ (hk d hd h.1).not_gt h.2⟩)
  exact ⟨n, fun d hd h ↦ le_of_not_gt fun ht ↦ disjoint_left.mp hn hd ⟨h, ht⟩⟩

/-- Finitely many points in one cone leave a smaller cone empty. -/
theorem deeper {z : Path} {k : ℕ} (h : (A ∩ cone z k).Finite) :
    ∃ n, Disjoint A (cone z n) := by
  have hv (d : D) (_ : d ∈ A ∩ cone z k) : ∀ᶠ n in atTop, d.1.1 < n :=
    eventually_gt_atTop _
  obtain ⟨n, hn, hu⟩ := ((eventually_ge_atTop k).and (h.eventually_all.mpr hv)).exists
  exact ⟨n, disjoint_left.mpr fun d hd hm ↦ (hu d ⟨hd, cone_anti _ hn hm⟩).not_ge hm.1⟩

theorem first_network : @CountableKNetwork D first := by
  let := first
  have : T2Space D := Apex.hausdorff origin Confined
  have : Countable ↥ScaleSets.finiteSupport := countable_finiteSupport.to_subtype
  suffices h : TestsConvergence origin (fun (z : ↥ScaleSets.finiteSupport) n ↦ (cone z n)ᶜ) from
    h.kNetwork (Apex.isolated origin Confined)
  intro A
  rw [first_iff]
  simp only [Set.sdiff_compl]
  constructor
  · intro ha z
    obtain ⟨k, hk⟩ := ha z z.property
    exact ⟨k, by rw [hk.inter_eq]; exact finite_empty⟩
  intro h z hz
  obtain ⟨_, hk⟩ := h ⟨z, hz⟩
  exact deeper hk

theorem first_both :
    @UnrestrictedFullTransversalDichotomy D first ∧ @PartialTransversalDichotomy D first := by
  let := first
  have : CountableKNetwork D := first_network
  have h : CountableCsStar D := CountableKNetwork.csStar
  exact ⟨Slice.unrestricted_of_csStar h, (CountableCsStar.transversal h).2⟩

/-- Both prescriptions give the exact convergence relations. -/
theorem tests_iff (f : BoundingIndex → ℕ → ℕ) (A : Set D) :
    (@Converges D first origin A ↔ Confined A) ∧
    (@Converges D (second f) origin A ↔ Bounded f A) :=
  ⟨first_iff, second_iff⟩

end TopologyByExample.Alpha.Transversal.Paths
