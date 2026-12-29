/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Resolved.Waerden.Limit

/-!
# A tensor square outside the class of van der Waerden ideal ultrafilters

Under CH there is a van der Waerden ideal ultrafilter u with no
uniform bound on the lengths of progressions that must occur in
images of its members. For each n there is a function gₙ such that
gₙ[A] contains an (n+1)-term progression for every A in u. Hence
the map sending (n,x) to gₙ(x) takes every member of the tensor
square to a set with arbitrarily long progressions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.Waerden

open Set Filter

open Cardinal SpmAndArxivSurveys

private theorem Stage.ideal {h : ℕ → ℕ} {u : Ultrafilter ℕ} (hu : Stage h u) :
    IsFamilyUltrafilter {A | IsVanDerWaerdenIdealSet A} u := by
  constructor
  · intro A ha
    obtain ⟨m, hm⟩ := ((mem_cofinite.mp ha).image h).bddAbove
    filter_upwards [hu.tends (m + 1)] with x hx
    exact Classical.byContradiction fun h' ↦ hx.not_gt (Nat.lt_succ_of_le
      (hm (mem_image_of_mem h (show x ∈ Aᶜ from h'))))
  · intro f
    obtain ⟨A, ha, k, hk, hav⟩ := hu.thin f
    refine ⟨A, ha, k, hk, fun a d hd ↦ ?_⟩
    by_contra! he
    exact hav (fun i ↦ a + i.val * d) ⟨a, d, hd, fun _ ↦ rfl⟩ fun i ↦ he i.val i.isLt

/-- TBE-OP-3014. The continuum hypothesis gives an ideal ultrafilter
whose tensor square is not an ideal ultrafilter for the van der Waerden ideal. -/
theorem not_product_closed (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ SpmVanDerWaerdenUltrafiltersProductClosed := by
  obtain ⟨u, hu, hlen⟩ := Tower.limit ch
  choose g hg using hlen
  let w := u.bind (fun n ↦ u.map (Nat.pair n))
  have hw : IsUltrafilterTensorProd u u w Nat.pairEquiv.symm := fun _ ↦ Iff.rfl
  intro hc
  let f (y : ℕ) := g y.unpair.1 y.unpair.2
  obtain ⟨A, ha, k, _, hk⟩ := (hc u u _ w hu.ideal hu.ideal hw).2 f
  have ht : Set.Ici k ∈ (u : Filter ℕ) :=
    hu.ideal.1 (mem_cofinite.mpr (by rw [compl_Ici]; exact finite_Iio _))
  obtain ⟨n, hn, hnk⟩ := Filter.nonempty_of_mem (inter_mem ((hw A).mp ha) ht)
  obtain ⟨a, d, hd, hprog⟩ := hg n _ hn
  obtain ⟨i, hi, hi'⟩ := hk a d hd
  obtain ⟨y, hy, he⟩ := hprog ⟨i, Nat.lt_succ_of_lt (hi.trans_le hnk)⟩
  exact hi' ⟨Nat.pair n y, hy, by simpa [f] using he⟩

end TopologyByExample.OpenProblems.Resolved.Waerden
