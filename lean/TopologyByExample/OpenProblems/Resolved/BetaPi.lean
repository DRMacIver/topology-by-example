/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Theorems.SparseTwin088
import Mathlib.Topology.Compactification.StoneCech

/-!
# An infinite test inside each open patch of an irreducible compactum

The argument with an irreducible surjection onto Cantor space and its
countable π-base follows Ferrer et al., *The Baire property and
precompact duality*, Corollary 3.7, which credits Roman Pol. We
also need all the test sets to avoid principal ultrafilters.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.CpBoolean

private abbrev Cnt := ℕ → Bool
private abbrev Beta := Ultrafilter ℕ

private theorem large (V : Set Cnt) (ho : IsOpen V) (hn : V.Nonempty) : V.Infinite := by
  obtain ⟨x, hx⟩ := hn
  intro h
  have hs : IsOpen ({x} : Set Cnt) := by
    have he : V \ (V \ {x}) = {x} := by ext; grind
    rw [← he]
    exact ho.sdiff (h.sdiff.isClosed)
  obtain ⟨F, v, hv, hF⟩ := isOpen_pi_iff.mp hs x rfl
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset F
  let y (i : ℕ) := if i = n then !(x n) else x i
  have he : y = x := hF fun i hi ↦ by
    simpa only [y, ite_eq_right (show i ≠ n from fun e ↦ hn (e ▸ hi))] using (hv i hi).2
  have := congrFun he n
  simp [y] at this

private theorem onto : ∃ g : Beta → Cnt, Continuous g ∧ Surjective g := by
  obtain ⟨t, ht⟩ := TopologicalSpace.exists_dense_seq Cnt
  let g := Ultrafilter.extend t
  have hg : Continuous g := continuous_ultrafilter_extend t
  have hd : DenseRange g := by
    refine ht.mono ?_
    rintro _ ⟨n, rfl⟩
    exact ⟨pure n, congrFun (ultrafilter_extend_extends t) n⟩
  exact ⟨g, hg, fun y ↦ (isCompact_range hg).isClosed.closure_subset (hd y)⟩

/-- An infinite test family in the remainder on some member of which
each continuous binary function is constant. -/
public theorem pi_family :
    ∃ V : ℕ → Set (Ultrafilter ℕ), (∀ i, (V i).Infinite) ∧ (∀ i n, pure n ∉ V i) ∧
      ∀ f : Ultrafilter ℕ → Bool, Continuous f →
        ∃ i, ∀ x ∈ V i, ∀ y ∈ V i, f x = f y := by
  obtain ⟨g, hg, hgs⟩ := onto
  obtain ⟨K, hk, hs, hmin⟩ := Sapirovskii.exists_minimal_isClosed_image_eq_univ hg hgs
  obtain ⟨B, hcount, -, hb⟩ := exists_countable_basis Cnt
  let D := {U ∈ B | U.Nonempty}
  have : Countable D := (hcount.mono (show D ⊆ B from fun _ h ↦ h.1)).to_subtype
  obtain ⟨W, hw, hp, -⟩ := hb.exists_subset_of_mem_open
    (mem_univ (fun _ : ℕ ↦ false)) isOpen_univ
  have : Nonempty D := ⟨⟨W, hw, _, hp⟩⟩
  obtain ⟨d, hd⟩ := exists_surjective_nat D
  let V (n : ℕ) := K ∩ g ⁻¹' (d n).val
  have hV (n : ℕ) : (V n).Infinite := by
    intro h
    refine large _ (hb.isOpen (d n).property.1) (d n).property.2 ((h.image g).subset ?_)
    intro y hy
    have hy' : y ∈ g '' K := hs.symm ▸ mem_univ _
    obtain ⟨x, hx, rfl⟩ := hy'
    exact ⟨x, ⟨hx, hy⟩, rfl⟩
  have refine_K (U : Set Beta) (hu : IsOpen U) {z : Beta} (hz : z ∈ K) (hz' : z ∈ U) :
      ∃ i, V i ⊆ U := by
    let T := (g '' (K \ U))ᶜ
    have ht : IsOpen T := (((hk.sdiff hu).isCompact.image hg).isClosed).isOpen_compl
    have hn : T.Nonempty := by
      by_contra h
      have he : g '' (K \ U) = univ := eq_univ_iff_forall.mpr fun y ↦
        Classical.byContradiction fun hy ↦ h ⟨y, hy⟩
      exact (show z ∈ K \ U by rw [hmin _ (hk.sdiff hu) sdiff_subset he]; exact hz).2 hz'
    obtain ⟨y, hy⟩ := hn
    obtain ⟨P, hP, hyp, hpu⟩ := hb.exists_subset_of_mem_open hy ht
    obtain ⟨i, hi⟩ := hd ⟨P, hP, y, hyp⟩
    refine ⟨i, fun x hx ↦ ?_⟩
    have hx' : g x ∈ P := by
      have hx' : g x ∈ (d i).val := hx.2
      rwa [hi] at hx'
    exact Classical.byContradiction fun h ↦ hpu hx' ⟨x, ⟨hx.1, h⟩, rfl⟩
  refine ⟨V, hV, fun i n h ↦ ?_, fun f hf ↦ ?_⟩
  · obtain ⟨j, hj⟩ := refine_K _ (ultrafilter_isOpen_basic {n}) h.1
      (Ultrafilter.mem_pure.mpr rfl)
    refine hV j ((finite_singleton (pure n)).subset fun u hu ↦ ?_)
    obtain ⟨m, hm, he⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) (hj hu)
    exact he.trans (congrArg pure (mem_singleton_iff.mp hm))
  · obtain ⟨x, hx⟩ := (hV 0).nonempty
    obtain ⟨i, hi⟩ := refine_K _ ((isOpen_discrete {f x}).preimage hf) hx.1 rfl
    exact ⟨i, fun y hy z hz ↦ (show f y = f x from hi hy).trans
      (show f z = f x from hi hz).symm⟩

end TopologyByExample.OpenProblems.Resolved.CpBoolean
