/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.CoherentTower
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Principles.Sentences

/-!
# No function agrees with the entire tower

Every row of a tower generating an ultrafilter eventually loses infinitely many
points. At the first stage when that happens, the lost points are a new part
of the support. Given a single function, some row almost decides its set of fixed
points. A later involution fixing and moving infinitely many points on that row
cannot agree with the function on the support of the involution.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Tr

open Filter TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A T ξ g : ZFSet.{u}}

/-- All subsets in the model are almost decided by some row. -/
@[expose] def Decides (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : Prop :=
  ∀ X ∈ M, DecidedByRow ZFSet.omega (aleph1In M) A X

private theorem infinite_often {X : ZFSet.{u}} (h : IsInfiniteSubOmega X) :
    ∃ᶠ i in atOmega, i ∈ X := by
  refine frequently_atOmega.mpr fun k hk ↦ ?_
  obtain ⟨i, hi, hki⟩ := h.2 k hk
  exact ⟨i, h.1 hi, hki, hi⟩

private theorem exists_drop (hAM : A ∈ M) (hA : IsDecreasingRows ZFSet.omega (aleph1In M) A)
    (hd : Decides M A) (hξ : ξ ∈ aleph1In M) :
    ∃ η ∈ aleph1In M, ∃ᶠ i in atOmega, ZFSet.pair ξ i ∈ A ∧ ZFSet.pair η i ∉ A := by
  let R := ZFSet.sep (fun i ↦ ZFSet.pair ξ i ∈ A) ZFSet.omega
  have hξM := trans aleph1In_mem hξ
  have hR : R ∈ M := by unfold R; in_model
  have hi : IsInfiniteSubOmega R := by
    refine ⟨ZFSet.sep_subset, fun k hk ↦ ?_⟩
    obtain ⟨i, hi, hki, h⟩ := hA.1 ξ hξ k hk
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, h⟩, hki⟩
  obtain ⟨X, hX, Y, -, hx, hy, hxy, hxi, hyi⟩ := exists_disjoint_infinite_split hR hi
  obtain ⟨η, hη, h | h⟩ := hd X hX
  · exact ⟨η, hη, ((infinite_often hxi).and_eventually (eventually_atOmega.mpr h)).mono
      fun _ hi ↦ ⟨(ZFSet.mem_sep.mp (hx hi.1)).2, fun h ↦ hi.2 h hi.1⟩⟩
  · refine ⟨η, hη, ((infinite_often hyi).and_eventually (eventually_atOmega.mpr h)).mono
      fun i hi ↦ ⟨(ZFSet.mem_sep.mp (hy hi.1)).2, fun h ↦ ?_⟩⟩
    exact ZFSet.notMem_empty i (hxy ▸ ZFSet.mem_inter.mpr ⟨hi.2 h, hi.1⟩)

/-- Above each stage there is a stage with a new infinite part in its support. -/
theorem exists_spare_after (hAM : A ∈ M) (hA : IsDecreasingRows ZFSet.omega (aleph1In M) A)
    (hd : Decides M A) (hξ : ξ ∈ aleph1In M) :
    ∃ η ∈ aleph1In M, ξ ∈ η ∧ HasSpare M A η := by
  obtain ⟨η, hη, ho⟩ := exists_drop hAM hA hd hξ
  induction η using ZFSet.inductionOn with
  | h η ih =>
    by_cases hex : ∃ β ∈ η, ∃ᶠ i in atOmega, ZFSet.pair ξ i ∈ A ∧ ZFSet.pair β i ∉ A
    · obtain ⟨β, hβ, ho'⟩ := hex
      exact ih β hβ (isOrdinal_aleph1In.isTransitive _ hη hβ) ho'
    have hξη : ξ ∈ η := by
      rcases (isOrdinal_aleph1In.mem hξ).mem_trichotomous (isOrdinal_aleph1In.mem hη) with
        h | rfl | h
      · exact h
      · obtain ⟨i, hi, hi'⟩ := ho.exists
        exact (hi' hi).elim
      · obtain ⟨i, ⟨hi, hi'⟩, h⟩ :=
          (ho.and_eventually (eventually_atOmega.mpr (hA.2 _ hξ _ h))).exists
        exact (hi' (h hi)).elim
    let r := ZFSet.sep (fun i ↦ ZFSet.pair ξ i ∈ A ∧ ZFSet.pair η i ∉ A) ZFSet.omega
    have hξM := trans aleph1In_mem hξ
    have hηM := trans aleph1In_mem hη
    have hr : r ∈ M := by unfold r; in_model
    refine ⟨η, hη, hξη, r, (mem_powersetIn omega_mem).mpr ⟨hr, ZFSet.sep_subset⟩,
      ⟨ZFSet.sep_subset, fun k hk ↦ ?_⟩, fun i hi ↦ (ZFSet.mem_sep.mp hi).2.2, fun β hβ ↦ ?_⟩
    · obtain ⟨i, hi, hki, hi'⟩ := frequently_atOmega.mp ho k hk
      exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, hi'⟩, hki⟩
    · by_contra h
      refine hex ⟨β, hβ, ?_⟩
      have h' : ∃ᶠ i in atOmega, ¬ (i ∈ r → ZFSet.pair β i ∈ A) :=
        fun hh ↦ h (hh.mono fun _ hh' ↦ of_not_not hh')
      exact h'.mono fun i hn ↦ ⟨(ZFSet.mem_sep.mp (not_imp.mp hn).1).2.1, (not_imp.mp hn).2⟩

/-- No map in the model agrees with all the involutions on their supports. -/
theorem Coherent.no_map (h : Coherent M A T) (hAM : A ∈ M)
    (hA : IsDecreasingRows ZFSet.omega (aleph1In M) A) (hd : Decides M A) (hg : g ∈ M) :
    ¬ ∀ η ∈ aleph1In M, ∀ᶠ i in atOmega, ZFSet.pair η i ∉ A → apply g i = apply (apply T η) i := by
  intro he
  let X := ZFSet.sep (fun i ↦ apply g i = i) ZFSet.omega
  have hX : X ∈ M := by unfold X; in_model
  obtain ⟨ξ, hξ, hx⟩ := hd X hX
  obtain ⟨η, hη, hξη, hsp⟩ := exists_spare_after hAM hA hd hξ
  obtain ⟨r, -, hr, hf, hm⟩ := h.moves η hη hsp
  have hh := (he η hη).and ((hr.2 ξ hξη).and eventually_mem_omega)
  rcases hx with hx | hx
  · obtain ⟨i, ⟨hi, hfi⟩, ⟨hgi, hξi, hiw⟩, hd⟩ :=
      (hf.and_eventually (hh.and (eventually_atOmega.mpr hx))).exists
    exact hd (hξi hi) (ZFSet.mem_sep.mpr ⟨hiw, (hgi (hr.1 i hi)).trans hfi⟩)
  · obtain ⟨i, ⟨hi, hmi⟩, ⟨hgi, hξi, -⟩, hd⟩ :=
      (hm.and_eventually (hh.and (eventually_atOmega.mpr hx))).exists
    exact hmi ((hgi (hr.1 i hi)).symm.trans (ZFSet.mem_sep.mp (hd (hξi hi))).2)

end TopologyByExample.Forcing.Internal.Tr
