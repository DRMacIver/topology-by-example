/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.LocalReturn
public import TopologyByExample.Theorems.ShrinkingPatch

/-!
# Infinite order from strong local homogeneity

Around a nonisolated point we choose disjoint neighbourhoods converging to it.
On these neighbourhoods we can prescribe arbitrarily long times before a point
returns, and glue the resulting maps into one homeomorphism of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [T2Space X] [FirstCountableTopology X]
  [StronglyLocallyHomogeneousSpace X]

private theorem shrinking_neighbourhoods (p : X) (hp : ¬ IsOpen ({p} : Set X)) :
    ∃ (U : ℕ → Set X) (q : ℕ → X), Pairwise (Disjoint on U) ∧ (∀ n, p ∉ U n) ∧
      (∀ V ∈ 𝓝 p, ∀ᶠ n in atTop, U n ⊆ V) ∧ (∀ n, U n ∈ 𝓝 (q n)) ∧
      ∀ n, ¬ IsOpen ({q n} : Set X) := by
  obtain ⟨W, hw, hpw, -, hm⟩ :=
    StronglyLocallyHomogeneousSpace.out p univ isOpen_univ (mem_univ _)
  obtain ⟨B, hb⟩ := (𝓝 p).exists_antitone_basis
  have step (n : ℕ) : ∃ (m : ℕ) (V : Set X) (x : X), n < m ∧ V ⊆ B n ∧
      Disjoint V (B m) ∧ V ∈ 𝓝 x ∧ ¬ IsOpen ({x} : Set X) := by
    obtain ⟨D, hd, hdo, hpd⟩ :=
      mem_nhds_iff.mp (inter_mem (hb.mem n) (hw.mem_nhds hpw))
    obtain ⟨x, hx, hxp⟩ : ∃ x ∈ D, x ≠ p := by
      by_contra! h
      exact hp ((Subset.antisymm (show D ⊆ {p} from fun z hz ↦ h z hz)
        (singleton_subset_iff.mpr hpd)) ▸ hdo)
    obtain ⟨f, hf, -⟩ := hm p hpw x (hd hx).2
    obtain ⟨S, T, hs, ht, hxs, hpt, hst⟩ := t2_separation hxp
    obtain ⟨m, hmn, hmt⟩ :=
      ((eventually_gt_atTop n).and (hb.eventually_subset (ht.mem_nhds hpt))).exists
    refine ⟨m, S ∩ D, x, hmn, fun z hz ↦ (hd hz.2).1, hst.mono inter_subset_left hmt,
      (hs.inter hdo).mem_nhds ⟨hxs, hx⟩, fun ho ↦ hp ?_⟩
    rw [← hf] at ho
    simpa [Set.preimage_singleton] using (ho.preimage f.continuous)
  choose m V x hlt hsub hdis hmem hno using step
  let a : ℕ → ℕ := Nat.rec 0 fun _ i ↦ m i
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ hlt (a n)
  have sep {i j : ℕ} (h : i < j) : Disjoint (V (a i)) (V (a j)) :=
    (hdis _).mono_right ((hsub _).trans (hb.antitone (ha.monotone (Nat.succ_le_of_lt h))))
  refine ⟨V ∘ a, x ∘ a, fun i j hij ↦ ?_, fun n hn ↦ ?_, fun D hD ↦ ?_,
    fun n ↦ hmem _, fun n ↦ hno _⟩
  · exact (lt_or_gt_of_ne hij).elim sep (fun h ↦ (sep h).symm)
  · exact disjoint_left.mp (hdis _) hn (mem_of_mem_nhds (hb.mem _))
  · exact (ha.tendsto_atTop.eventually (hb.eventually_subset hD)).mono
      fun n hn ↦ (hsub _).trans hn

/-- Strong local homogeneity and a torsion homeomorphism group force finiteness
in first-countable Hausdorff spaces. -/
theorem finite_of_firstCountable_slh_torsion {X : Type*} [TopologicalSpace X]
    [T2Space X] [FirstCountableTopology X] [StronglyLocallyHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] :
    Finite X := by
  suffices DiscreteTopology X from discrete_torsionHomeo_finite
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro p
  by_contra hp
  obtain ⟨U, q, hd, hpu, ht, hq, hn⟩ := shrinking_neighbourhoods p hp
  choose f hf hr using fun n ↦ exists_local_nonreturn (q n) (hn n) (U n) (hq n) n
  obtain ⟨g, hg⟩ := exists_shrinking_patch p U hd hpu ht f hf
  obtain ⟨n, hpos, he⟩ := TorsionHomeomorphismGroup.out g
  have hm : MapsTo (f n) (U n) (U n) := by
    intro y hy
    by_contra h
    apply h
    rwa [(f n).injective (hf n _ h)]
  have same (i : ℕ) : g^[i] (q n) = (f n)^[i] (q n) := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [iterate_succ_apply', ih, iterate_succ_apply']
      exact hg n (hm.iterate i (mem_of_mem_nhds (hq n)))
  exact hr n n hpos le_rfl ((same n).symm.trans (congrFun he (q n)))

end TopologyByExample.HomeoGroups
