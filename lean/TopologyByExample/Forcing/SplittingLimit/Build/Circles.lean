/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Records

/-!
# Countable neighbourhood bases for a splitting

Record numbers and coordinate numbers control the shrinking of a neighbourhood.
The initial windows use injections of the countable sets into the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b e x y s U n m F : ZFSet.{u}}

theorem omega_sub (hn : n ∈ ZFSet.omega) (hm : m ∈ n) : m ∈ ZFSet.omega :=
  isOrdinal_omega.subset_of_mem hn hm

theorem omega_subset (hn : n ∈ ZFSet.omega) (hm : m ∈ n) : m ⊆ n :=
  (isOrdinal_omega.mem hn).subset_of_mem hm

theorem omega_comp (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) : m ⊆ n ∨ n ∈ m := by
  rcases (isOrdinal_omega.mem hm).mem_trichotomous
    (isOrdinal_omega.mem hn) with h | rfl | h
  · exact .inl (omega_subset hn h)
  · exact .inl fun _ h ↦ h
  exact .inr h

theorem largest {A : Set ZFSet.{u}} (hs : A.Finite) (ho : ∀ i ∈ A, i ∈ ZFSet.omega)
    (he : A.Nonempty) : ∃ i ∈ A, ∀ j ∈ A, j ⊆ i := by
  obtain ⟨i, hi, hm⟩ := Set.exists_max_image _ ZFSet.rank hs he
  exact ⟨i, hi, fun j hj ↦ (omega_comp (ho i hi) (ho j hj)).resolve_right fun h ↦
    (hm j hj).not_gt (ZFSet.rank_lt_of_mem h)⟩

theorem late_window_sub (he : IsInjection a ZFSet.omega e) (hs : F ⊆ a)
    (hf : {i | i ∈ F}.Finite) : Late (fun n ↦ F ⊆ window a e n) :=
  (late_fin (p := fun i n ↦ i ∈ window a e n) hf
    (fun _ hi ↦ late_window he (hs hi))).mono fun _ _ h _ hi ↦ h _ hi

/-- The basic neighbourhood fixed by the first coordinates of an enumeration. -/
def disc (a e s n : ZFSet.{u}) := hood s (window a e n)

theorem disc_mem (ha : a ∈ V) (he : IsInjection a ZFSet.omega e)
    (hn : n ∈ ZFSet.omega) : disc a e s n ∈ basic V a :=
  hood_mem ha ((mem_finSubsetsIn_iff ha).mpr ⟨fun _ hx ↦ (mem_window.mp hx).1,
    window_finite he hn⟩)

theorem disc_mono (hm : m ⊆ n) (hh : Hits x (disc a e s n)) :
    Hits x (disc a e s m) :=
  hits_hood.mpr fun _ hi ↦ hits_hood.mp hh _ (window_mono hm hi)

theorem disc_refines (ha : a ∈ V) (he : IsInjection a ZFSet.omega e)
    (hu : U ∈ basic V a) (hs : Hits s U) :
    Late (fun n ↦ ∀ x, Hits x (disc a e s n) → Hits x U) := by
  have hf := (mem_basic hu).2.1
  have hp := (mem_finSubsetsIn_iff ha).mp hf
  exact (late_window_sub he hp.1 hp.2).mono fun _ _ h _ hx ↦ hs.of_hood h hx

theorem exists_coordinate (hx : x ⊆ a) (hy : y ⊆ a) (hn : x ≠ y) :
    ∃ i ∈ a, ¬ (i ∈ x ↔ i ∈ y) := by
  by_contra h
  exact hn (ZFSet.ext fun i ↦ ⟨fun hi ↦ Classical.byContradiction fun hn ↦
    h ⟨i, hx hi, fun he ↦ hn (he.mp hi)⟩, fun hi ↦ Classical.byContradiction fun hn ↦
    h ⟨i, hy hi, fun he ↦ hn (he.mpr hi)⟩⟩)

theorem disc_separates (he : IsInjection a ZFSet.omega e) (hb : b ⊆ a)
    (hx : x ⊆ b) (hne : s ∩ b ≠ x) :
    Late (fun n ↦ ∀ y, Hits y (disc a e s n) → y ∩ b ≠ x) := by
  obtain ⟨i, hi, h⟩ := exists_coordinate
    (show s ∩ b ⊆ b from fun _ hm ↦ (ZFSet.mem_inter.mp hm).2) hx hne
  refine (late_window he (hb hi)).mono fun n _ hw y hh heq ↦ h ?_
  rw [← heq, ZFSet.mem_inter, ZFSet.mem_inter, (hits_hood.mp hh i hw)]

/-- A splitting problem, restricted to records whose specified point lies below s. -/
structure Scene (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The current level. -/
  a : ZFSet.{u}
  /-- The compact space at this level. -/
  K : ZFSet.{u}
  /-- The family of active records. -/
  R : ZFSet.{u}
  /-- The point being split. -/
  s : ZFSet.{u}
  /-- Natural number indices for the coordinates of the level. -/
  e : ZFSet.{u}
  /-- Natural number indices for the active records. -/
  g : ZFSet.{u}
  am : a ∈ V
  km : K ∈ V
  hit : s ∈ K
  em : e ∈ V
  gm : g ∈ V
  ie : IsInjection a ZFSet.omega e
  ig : IsInjection R ZFSet.omega g
  act : Active V a K R
  relevant : ∀ r ∈ R, Under s r

namespace Scene

variable (C : Scene V) {r q k : ZFSet.{u}}

/-- The k-th shrinking clopen around s. -/
def ball (k : ZFSet.{u}) := disc C.a C.e C.s k

/-- A finite list of opponents at equal or greater ranks. -/
def higher (r k : ZFSet.{u}) :=
  ZFSet.sep (fun q ↦ r ≠ q ∧ low r ⊆ low q) (window C.R C.g k)

theorem mem_higher : q ∈ C.higher r k ↔
    q ∈ window C.R C.g k ∧ r ≠ q ∧ low r ⊆ low q := ZFSet.mem_sep

theorem ball_basic (hk : k ∈ ZFSet.omega) : C.ball k ∈ basic V C.a :=
  disc_mem C.am C.ie hk

theorem ball_mono (h : m ⊆ n) (hh : Hits x (C.ball n)) : Hits x (C.ball m) :=
  disc_mono h hh

theorem sm : C.s ∈ V := trans C.km C.hit

theorem row_mem (hr : r ∈ C.R) : r ∈ V := trans C.act.mem hr

theorem num_omega (hr : r ∈ C.R) : apply C.g r ∈ ZFSet.omega :=
  apply_mem_codomain C.ig.1 hr

theorem ball_covers (hu : U ∈ basic V C.a) (hs : Hits C.s U) :
    Late (fun n ↦ ∀ x, Hits x (C.ball n) → Hits x U) := disc_refines C.am C.ie hu hs

theorem higher_finite (hk : k ∈ ZFSet.omega) : {q | q ∈ C.higher r k}.Finite :=
  (window_finite C.ig hk).subset fun _ h ↦ (C.mem_higher.mp h).1

theorem higher_mono (h : m ⊆ n) : C.higher r m ⊆ C.higher r n := by
  intro q hq
  obtain ⟨hq, hs⟩ := C.mem_higher.mp hq
  exact C.mem_higher.mpr ⟨window_mono h hq, hs⟩

end Scene

end TopologyByExample.Forcing.SplittingLimit.Build
