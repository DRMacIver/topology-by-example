/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined

/-!
# TBE-OP-5145: no first-countable well-filtered coherent $T_1$ space fails to be KC

The statement asks for a first-countable $T_1$ space that is well-filtered and coherent but not a
KC-space. No such space exists. If a compact set $K$ were not closed, first countability would give
a sequence $u_n$ in $K$ converging to a point $x$ outside $K$; by $T_1$ each point other than $x$
occurs only finitely often in the sequence. Each tail $\{u_n : n \ge N\}$ is the intersection of $K$
with the compact set formed by the tail and its limit, hence compact by coherence (all sets are
saturated in a $T_1$ space). These tails form a filtered family of compact saturated sets with empty
intersection, so well-filteredness would make one of them empty, which is absurd. A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5145

open TopologyByExample TopologyByExample.OpenProblems
open Set Filter Topology

private theorem isSaturated_of_t1Space {X : Type*} [TopologicalSpace X] [T1Space X] (S : Set X) :
    IsSaturated S :=
  isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
    have hEq : a = b := by simpa [SpecLE] using hab
    exact hEq ▸ ha

/-- A first-countable well-filtered coherent $T_1$ space is a KC-space: every compact subset is
closed. -/
theorem kcSpace_of_t1_wellFiltered_coherent_firstCountable {X : Type*} [TopologicalSpace X]
    [T1Space X] [WellFilteredSpace X] [CoherentSpace X] [FirstCountableTopology X] :
    KCSpace X := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hcl
  rw [← closure_subset_iff_isClosed] at hcl
  obtain ⟨x, hxcl, hxK⟩ := Set.not_subset.1 hcl
  obtain ⟨u, huK, hux⟩ := mem_closure_iff_seq_limit.1 hxcl
  have hev : ∀ c, c ≠ x → ∀ᶠ n in atTop, u n ≠ c := fun c hc ↦
    hux (isOpen_compl_singleton.mem_nhds hc.symm)
  let L : ℕ → Set X := fun N ↦ u '' Ici N
  have hLc : ∀ N, IsCompact (L N) := by
    intro N
    have h1 : Tendsto (fun n ↦ u (n + N)) atTop (𝓝 x) := hux.comp (tendsto_add_atTop_nat N)
    have h3 : L N = K ∩ insert x (range fun n ↦ u (n + N)) := by
      ext y
      constructor
      · rintro ⟨n, hn, rfl⟩
        exact ⟨huK n, Or.inr ⟨n - N, by simp [Nat.sub_add_cancel (mem_Ici.1 hn)]⟩⟩
      · rintro ⟨hyK, rfl | ⟨n, rfl⟩⟩
        · exact absurd hyK hxK
        · exact ⟨n + N, mem_Ici.2 (Nat.le_add_left _ _), rfl⟩
    rw [h3]
    exact CoherentSpace.isCompact_inter _ _ hK (isSaturated_of_t1Space _)
      h1.isCompact_insert_range (isSaturated_of_t1Space _)
  have hdir : DirectedOn (· ⊇ ·) (range L) := by
    rintro _ ⟨M, rfl⟩ _ ⟨N, rfl⟩
    exact ⟨L (max M N), ⟨_, rfl⟩, image_mono (Ici_subset_Ici.2 (le_max_left M N)),
      image_mono (Ici_subset_Ici.2 (le_max_right M N))⟩
  have hinter : ⋂₀ range L ⊆ ∅ := by
    intro y hy
    simp only [mem_sInter, mem_range, forall_exists_index, forall_apply_eq_imp_iff] at hy
    have hyx : y ≠ x := by
      obtain ⟨n, -, hn⟩ := hy 0
      exact fun h ↦ hxK (h ▸ hn ▸ huK n)
    obtain ⟨N, hN⟩ := (hev y hyx).exists_forall_of_atTop
    obtain ⟨n, hn, hny⟩ := hy N
    exact hN n hn hny
  obtain ⟨K', hK'mem, hK'⟩ := WellFilteredSpace.exists_subset_of_sInter_subset (range L)
    (range_nonempty L) hdir (by rintro _ ⟨N, rfl⟩; exact ⟨hLc N, isSaturated_of_t1Space _⟩)
    ∅ isOpen_empty hinter
  obtain ⟨N, rfl⟩ := hK'mem
  exact hK' ⟨N, mem_Ici.2 le_rfl, rfl⟩

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5145: every first-countable well-filtered coherent $T_1$ space is a KC-space, so the row
is empty. -/
theorem disproved :
    ¬NonHausdorffDomainTheoryRowMUA5x027T1AndNotKcSpaceAndWellFilteredAndCoherHE40CF9 :=
  fun ⟨_, _, _, _, hkc, _, _, _⟩ ↦ hkc kcSpace_of_t1_wellFiltered_coherent_firstCountable

end TopologyByExample.OpenProblems.Solutions.TbeOp5145
