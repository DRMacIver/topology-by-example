/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.CompactOpen
public import TopologyByExample.Theorems.StrongFrechetUrysohn
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Strong Fréchet selection from finite approximation

A local form of the argument for dense directed subsets of irreducibles
in TopologyByExample.Theorems.SparseTwin047. Start with all the common
predecessors available in a decreasing sequence of sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Convergence

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- Finite sets approximating one point from below, in the sense of
neighbourhoods. The individual generators need not lie below the point. -/
def Approximable (x : X) : Prop :=
  ∀ U, IsOpen U → x ∈ U → ∃ F ⊆ U, F.Finite ∧ saturation F ∈ 𝓝 x

variable {A : ℕ → Set X}

/-- For decreasing rows, each containing x in its closure, there are
enough common predecessors to meet every neighbourhood of x. -/
theorem Approximable.meet (ha : Approximable x) (hd : Antitone A)
    (hx : ∀ n, x ∈ closure (A n)) (U : Set X) (ho : IsOpen U) (hu : x ∈ U) :
    ∃ d ∈ U, ∀ n, ∃ z ∈ A n, SpecLE d z := by
  classical
  obtain ⟨F, hf, he, h⟩ := ha _ ho hu
  by_contra! ht
  choose m hm using fun d : F ↦ ht d (hf d.property)
  have : Finite F := he
  obtain ⟨n, hn⟩ := (finite_range m).exists_le
  obtain ⟨z, hz, hzn⟩ := mem_closure_iff_nhds.mp (hx n) _ h
  obtain ⟨d, hdf, hdz⟩ := mem_saturation_iff.mp hz
  exact hm ⟨d, hdf⟩ z (hd (hn _ (mem_range_self _)) hzn) hdz

/-- The common predecessors can be thinned to a directed system. -/
theorem Approximable.directed (ha : Approximable x) (hd : Antitone A)
    (hx : ∀ n, x ∈ closure (A n)) :
    ∃ D : Set X, x ∈ closure D ∧ DirectedOn SpecLE D ∧
      ∀ d ∈ D, ∀ n, ∃ z ∈ A n, SpecLE d z := by
  let B := {d | ∀ n, ∃ z ∈ A n, SpecLE d z}
  let P : Set (Set X) := {C | IsSaturated C ∧ x ∈ closure Cᶜ}
  have he : Bᶜ ∈ P := by
    refine ⟨isSaturated_iff_forall_specLE.mpr ?_, mem_closure_iff.mpr ?_⟩
    · intro d ht e hde hb
      refine ht fun n ↦ ?_
      obtain ⟨z, hz, hez⟩ := hb n
      exact ⟨z, hz, hde.trans hez⟩
    intro U ho hu
    rw [compl_compl]
    exact ha.meet hd hx U ho hu
  have chain (c : Set (Set X)) (hs : c ⊆ P) (hc : IsChain (· ⊆ ·) c)
      (hn : c.Nonempty) : ∃ T ∈ P, ∀ C ∈ c, C ⊆ T := by
    refine ⟨⋃₀ c, ⟨isSaturated_iff_forall_specLE.mpr ?_, mem_closure_iff.mpr ?_⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
    · rintro a ⟨C, hC, h⟩ b hab
      exact ⟨C, hC, isSaturated_iff_forall_specLE.mp (hs hC).1 _ h _ hab⟩
    intro U ho hu
    obtain ⟨F, hf, hfin, hm⟩ := ha _ ho hu
    by_contra h
    have ht : F ⊆ ⋃₀ c := fun d hdf ↦ by_contra fun hn ↦ h ⟨d, hf hdf, hn⟩
    obtain ⟨C, hC, he'⟩ :=
      hc.directedOn.exists_mem_subset_of_finite_of_subset_sUnion hn hfin ht
    obtain ⟨d, ht', hd'⟩ := mem_closure_iff_nhds.mp (hs hC).2 _ hm
    obtain ⟨a, ha', hda⟩ := mem_saturation_iff.mp ht'
    exact hd' (isSaturated_iff_forall_specLE.mp (hs hC).1 _ (he' ha') _ hda)
  obtain ⟨C, hbc, hm⟩ := zorn_subset_nonempty P chain _ he
  have hc : C ∈ P := hm.prop
  have above (d : X) (hd' : d ∈ Cᶜ) : ∃ U ∈ 𝓝 x, ∀ y ∈ U ∩ Cᶜ, SpecLE d y := by
    let T := C ∪ saturation {d}
    have ht : IsSaturated T := by
      apply isSaturated_iff_forall_specLE.mpr
      rintro a (ha' | ha') y h
      · exact Or.inl (isSaturated_iff_forall_specLE.mp hc.1 _ ha' _ h)
      · exact Or.inr (isSaturated_iff_forall_specLE.mp (isSaturated_saturation _) _ ha' _ h)
    have h : x ∉ closure Tᶜ := by
      intro h
      have eq : C = T := hm.eq_of_le ⟨ht, h⟩ subset_union_left
      exact hd' (eq.symm ▸ (show d ∈ T from Or.inr (mem_saturation_singleton d)))
    refine ⟨T, ?_, fun y hy ↦ ?_⟩
    · simpa using (mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds (mem_compl h))
        (compl_subset_compl.mpr subset_closure))
    have hy' : y ∈ saturation {d} := hy.1.resolve_left hy.2
    simpa only [saturation_singleton_eq, mem_ofPred_eq] using hy'
  refine ⟨Cᶜ, hc.2, ?_, fun d h ↦ by_contra fun ht ↦ h (hbc ht)⟩
  intro a ha' b hb
  obtain ⟨U, hu, he'⟩ := above _ ha'
  obtain ⟨V, hv, hf'⟩ := above _ hb
  obtain ⟨y, ⟨hy, hy'⟩, hyc⟩ := mem_closure_iff_nhds.mp hc.2 _ (inter_mem hu hv)
  exact ⟨y, hyc, he' y ⟨hy, hyc⟩, hf' y ⟨hy', hyc⟩⟩

/-- We can require the choice in each row to dominate a member of an
increasing sequence converging to x. -/
theorem Approximable.sequence [CountablyTightSpace X] (ha : Approximable x) (hd : Antitone A)
    (hx : ∀ n, x ∈ closure (A n)) :
    ∃ d a : ℕ → X, (∀ n, a n ∈ A n ∧ SpecLE (d n) (a n) ∧ SpecLE (d n) (d (n+1))) ∧
      Tendsto d atTop (𝓝 x) ∧ Tendsto a atTop (𝓝 x) := by
  obtain ⟨D, he, ht, hw⟩ := ha.directed hd hx
  obtain ⟨C, hc, hcc, hx'⟩ := CountablyTightSpace.out D x he
  obtain ⟨q, hq⟩ := hcc.exists_eq_range (show C.Nonempty from by
    simpa using mem_closure_iff.mp hx' _ isOpen_univ (mem_univ x))
  have hqd n : q n ∈ D := hc (hq.symm ▸ mem_range_self n)
  have step (n : ℕ) (p : D) : ∃ z : D, SpecLE p.val z.val ∧ SpecLE (q (n+1)) z.val := by
    obtain ⟨z, hz, hpz, hqz⟩ := ht p.val p.property _ (hqd (n+1))
    exact ⟨⟨z, hz⟩, hpz, hqz⟩
  choose f hf hg using step
  let r : ℕ → D := Nat.rec ⟨q 0, hqd 0⟩ f
  let d (n : ℕ) := (r n).val
  have hdq (n : ℕ) : SpecLE (q n) (d n) := by
    cases n with
    | zero => exact specLE_refl _
    | succ n => exact hg n (r n)
  have hm (n : ℕ) : SpecLE (d n) (d (n+1)) := hf n (r n)
  have hlim : Tendsto d atTop (𝓝 x) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    obtain ⟨z, hz, hzc⟩ := mem_closure_iff.mp hx' _ ho hu
    obtain ⟨n, rfl⟩ := hq ▸ hzc
    refine (eventually_ge_atTop n).mono fun m hle ↦ ?_
    induction hle with
    | refl => exact specLE_iff_forall_isOpen.mp (hdq n) U ho hz
    | step _ ih => exact specLE_iff_forall_isOpen.mp (hm _) U ho ih
  choose a ha' had using fun n ↦ hw (d n) (r n).property n
  refine ⟨d, a, fun n ↦ ⟨ha' n, had n, hm n⟩, hlim, tendsto_nhds.mpr fun U ho hu ↦ ?_⟩
  exact (hlim.eventually (ho.mem_nhds hu)).mono fun n hn ↦
    specLE_iff_forall_isOpen.mp (had n) U ho hn

theorem strong_of_approx [CountablyTightSpace X] (h : ∀ x : X, Approximable x) :
    StronglyFrechetUrysohn X := by
  intro A x hd hx
  obtain ⟨_, a, ha, _, ht⟩ := (h x).sequence hd hx
  exact ⟨a, fun n ↦ (ha n).1, ht⟩

theorem approx_scott [PrespectralSpace X] [ScottTopologySpace X] (x : X) : Approximable x := by
  intro U ho hu
  obtain ⟨K, ⟨hk, hc⟩, hx, hs⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hu ho
  obtain ⟨D, hd, hf, he⟩ := finite_generators hc hk
  exact ⟨D, hd.trans hs, hf, mem_of_superset (hk.mem_nhds hx) he⟩

theorem strong_scott [PrespectralSpace X] [ScottTopologySpace X] [CountablyTightSpace X] :
    StronglyFrechetUrysohn X := strong_of_approx approx_scott

end TopologyByExample.ScottGame.Convergence
