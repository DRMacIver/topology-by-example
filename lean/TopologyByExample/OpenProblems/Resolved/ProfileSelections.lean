/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProfileMatrix
import all TopologyByExample.OpenProblems.Resolved.GenericCube
import Mathlib.Tactic

/-!
# Choosing observations to witness adherence

A family of observations either depends on a single countable set, or
we can successively choose observations flexible off all previous
supports for ω₁ steps. In the first case there are at most continuum
many types of columns, and in the second case genericity takes care of
all finite tests sufficiently far out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal TopologyByExample.PLotsSpace

namespace TopologyByExample.OpenProblems.Resolved.ProfileFunctional

local notation "Ω" => OmegaOne
local notation "Γ" => OmegaTwo

private theorem variation (t : Test) (C : Set Γ) (h : ¬ Flexible t C)
    (u v : Col) (he : EqOn u v C) : t.f u = t.f v := by
  classical
  let z : Col := t.S.indicator (u - v)
  have hz : t.f z = t.f (u - v) := t.agree _ _ (fun _ hx ↦ indicator_of_mem hx _)
  by_contra hn
  refine h ⟨z, fun i hi ↦ ?_, by rw [hz, map_sub]; exact sub_ne_zero.mpr hn⟩
  have hs : i ∈ t.S := by
    by_contra h'
    exact hi (indicator_of_notMem h' _)
  exact ⟨hs, fun h' ↦ hi (by simp [z, hs, he h'])⟩

private theorem fresh_sequence (D : Set Test)
    (hd : ∀ C : Set Γ, C.Countable → ∃ t ∈ D, Flexible t C) :
    ∃ t : Ω → Test, (∀ j, t j ∈ D) ∧ Fresh t := by
  classical
  let U (i : Ω) (t : Ω → Test) := ⋃ j ∈ Iio i, (t j).S
  let R (i : Ω) (t : Ω → Test) (s : Test) := s ∈ D ∧ Flexible s (U i t)
  have : Nonempty Test := ⟨⟨0, fun _ ↦ ⊥, fun _ _ _ ↦ rfl⟩⟩
  have hR (i : Ω) (t u : Ω → Test) (s : Test) (he : ∀ j < i, t j = u j)
      (h : R i t s) : R i u s := by
    have hU : U i t = U i u := by
      unfold U
      exact iUnion_congr fun j ↦ iUnion_congr fun hj ↦ by rw [he j hj]
    exact ⟨h.1, hU ▸ h.2⟩
  obtain ⟨t, ht⟩ := GenericCube.exists_rec R hR
    (fun i t ↦ hd (U i t) ((OmegaOne.countable_Iio i).biUnion fun j _ ↦ (t j).small))
  refine ⟨t, fun j ↦ (ht j).1, ?_⟩
  intro C hC
  let K := C ∩ ⋃ i, (t i).S
  have : Countable K := (hC.mono inter_subset_left).to_subtype
  choose a ha using fun x : K ↦ mem_iUnion.mp x.property.2
  obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  refine ⟨i, fun j hj ↦ ?_⟩
  obtain ⟨z, hz, hn⟩ := (ht j).2
  refine ⟨z, fun x hx ↦ ⟨(hz x hx).1, fun h ↦ (hz x hx).2 ?_⟩, hn⟩
  let x' : K := ⟨x, h, mem_iUnion.mpr ⟨j, (hz x hx).1⟩⟩
  exact mem_iUnion₂.mpr ⟨a x', (hi (mem_range_self _)).trans_lt hj, ha x'⟩

/-- Every finite test at a point succeeds on some observation. -/
def Approximates (m : Γ → Col) (D : Set Test) (x : Γ → ZMod 2) : Prop :=
  ∀ F : Finset Γ, ∃ t ∈ D, ∀ b ∈ F, t.f (m b) = x b

variable {m : Γ → Col} {D : Set Test} {x : Γ → ZMod 2}

private theorem shared (h : Cardinals.GCH.{0}) (ha : Approximates m D x)
    {C : Set Γ} (hc : C.Countable) (hn : ∀ t ∈ D, ¬ Flexible t C) :
    ∃ E ⊆ D, #E ≤ ℵ₁ ∧ Approximates m E x := by
  classical
  have : Countable C := hc
  let code (b : Γ) := ((fun i : C ↦ m b i.val), x b)
  let K (F : Finset Γ) := F.image code
  choose r hr using fun y : range K ↦ y.property
  choose t ht he using fun y ↦ ha (r y)
  have hk : #(range K) ≤ ℵ₁ :=
    (mk_set_le _).trans (finset_le (prod_le (countable_domain h)
      (mk_le_aleph0.trans (aleph0_le_aleph 1))))
  refine ⟨range t, range_subset_iff.mpr ht, mk_range_le.trans hk, fun F ↦ ?_⟩
  let y : range K := ⟨K F, mem_range_self _⟩
  refine ⟨t y, mem_range_self _, fun b hb ↦ ?_⟩
  have hmem : code b ∈ K (r y) := by rw [hr]; exact Finset.mem_image_of_mem _ hb
  obtain ⟨a, h', he'⟩ := Finset.mem_image.mp hmem
  have eq : EqOn (m a) (m b) C := fun i hi ↦
    congrFun (congrArg Prod.fst he') ⟨i, hi⟩
  rw [← variation (t y) C (hn _ (ht _)) _ _ eq, he y a h']
  exact congrArg Prod.snd he'

private theorem witnesses (hm : Generic m) (t : Finset Γ → Ω → Test)
    (hd : ∀ F j, t F j ∈ D) (he : ∀ F j, ∀ b ∈ F, (t F j).f (m b) = x b)
    (hf : ∀ F, Fresh (t F)) : ∃ E ⊆ D, #E ≤ ℵ₁ ∧ Approximates m E x := by
  classical
  choose r hr using fun F ↦ hm _ (hf F)
  let liftF (a : Γ) (F : Finset (Iio a)) : Finset Γ := F.image Subtype.val
  choose g hg using fun a ↦ bound (finset_le (mk_initial a)) (r ∘ liftF a)
  let u : ℕ → Γ := Nat.rec (motive := fun _ ↦ Γ) ⊥ (fun _ b ↦ max b (g b))
  have hu : Monotone u := monotone_nat_of_le_succ fun _ ↦ le_max_left _ _
  let E (n : ℕ) := ⋃ F : Finset (Iio (u n)), range (t (liftF (u n) F))
  refine ⟨⋃ n, E n, iUnion_subset fun n ↦ iUnion_subset fun F ↦
    range_subset_iff.mpr (hd _), ?_, fun F ↦ ?_⟩
  · exact union_le (mk_le_aleph0.trans (aleph0_le_aleph 1)) fun n ↦
      union_le (finset_le (mk_initial (u n))) fun _ ↦ mk_range_le.trans mk_omega.le
  have hb : ∀ᶠ n : ℕ in Filter.atTop, ∀ b ∈ F, b < u (n+1) → b < u n := by
    refine (Filter.eventually_all_finite F.finite_toSet (p := fun b n ↦
      b < u (n+1) → b < u n)).mpr ?_
    intro b _
    rcases Classical.em (∃ k : ℕ, b < u k) with h | h
    · obtain ⟨k, hk⟩ := h
      exact (Filter.eventually_ge_atTop k).mono fun _ h _ ↦ hk.trans_le (hu h)
    exact Filter.Eventually.of_forall fun n he ↦ (h ⟨n+1, he⟩).elim
  obtain ⟨n, hn⟩ := hb.exists
  have chooseH (a : Γ) : ∃ H : Finset (Iio a), ∀ b ∈ F, b < a → b ∈ liftF a H := by
    refine ⟨F.subtype (fun b : Γ ↦ b < a), fun b h hl ↦ ?_⟩
    exact Finset.mem_image.mpr ⟨⟨b, hl⟩, Finset.mem_subtype.mpr h, rfl⟩
  obtain ⟨H, hB⟩ := chooseH (u n)
  let B := liftF (u n) H
  have hr' : r B < u (n+1) := (hg (u n) H).trans_le (le_max_right _ _)
  obtain ⟨j, hj⟩ := hr B (F \ B) x fun b hb ↦ by
    obtain ⟨h, hn'⟩ := Finset.mem_sdiff.mp hb
    exact lt_of_not_ge fun hl ↦ hn' (hB b h (hn b h (hl.trans_lt hr')))
  refine ⟨t B j, mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨H, mem_range_self _⟩⟩,
    fun b hb ↦ ?_⟩
  by_cases h : b ∈ B
  · exact he B j b h
  exact hj _ (Finset.mem_sdiff.mpr ⟨hb, h⟩)

/-- At most ℵ₁ observations are needed to witness adherence. -/
theorem small_witness (h : Cardinals.GCH.{0}) (hm : Generic m) (ha : Approximates m D x) :
    ∃ E ⊆ D, #E ≤ ℵ₁ ∧ Approximates m E x := by
  let A (F : Finset Γ) := {t ∈ D | ∀ b ∈ F, t.f (m b) = x b}
  by_cases hF : ∀ F C, C.Countable → ∃ t ∈ A F, Flexible t C
  · choose t ht hf using fun F ↦ fresh_sequence (A F) (hF F)
    exact witnesses hm t (fun F j ↦ (ht F j).1) (fun F j ↦ (ht F j).2) hf
  push Not at hF
  obtain ⟨F, C, hc, hn⟩ := hF
  have ha' : Approximates m (A F) x := by
    intro H
    obtain ⟨t, ht, he⟩ := ha (F ∪ H)
    exact ⟨t, ⟨ht, fun _ hb ↦ he _ (Finset.mem_union_left _ hb)⟩,
      fun _ hb ↦ he _ (Finset.mem_union_right _ hb)⟩
  obtain ⟨E, he, hl, hx⟩ := shared h ha' hc hn
  exact ⟨E, fun _ h ↦ (he h).1, hl, hx⟩

end TopologyByExample.OpenProblems.Resolved.ProfileFunctional
