/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Expanded.Choquet
import all TopologyByExample.Theorems.QuasiOuter
public import TopologyByExample.Theorems.SparseTwin051

/-!
# What a convergent strategy supplies over a compact set

Strengthen the compact-tree argument of QuasiOuter and DomainQuasiCount.
One countable family of ambient opens gives neighbourhood bases at all
points of a compact set of predecessors inside any prescribed Gδ.
Neither separation nor local compactness is needed for this direction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ConvergentlyStronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X] {K A : Set X}

/-- One countable family gives *ambient* neighbourhood bases along a subset. -/
@[expose] def BasesAlong (A : Set X) : Prop :=
  ∃ B : Set (Set X), B.Countable ∧ (∀ U ∈ B, IsOpen U) ∧
    ∀ x ∈ A, ∀ U ∈ 𝓝 x, ∃ W ∈ B, x ∈ W ∧ W ⊆ U

/-- An intermediate saturated set, compact and of countable character,
whose generating witnesses have a common countable family of local bases. -/
theorem compact_between_gdelta (h : ConvergentlyStronglyChoquetSpace X)
    (hk : IsCompact K) (hg : IsGδ A) (hs : K ⊆ A) :
    ∃ L : Set X, K ⊆ L ∧ L ⊆ A ∧ IsCompact L ∧ (𝓝ˢ L).IsCountablyGenerated ∧
      ∃ Y ⊆ L, L ⊆ saturation Y ∧ BasesAlong Y := by
  classical
  obtain ⟨G, ho, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hg
  obtain ⟨V, hv, hw⟩ := h
  let W (n : ℕ) (t : History X n) (p : X × Set X) :=
    if p.1 ∈ G n then V n t p ∩ G n else V n t p
  have hsub (n t p) : W n t p ⊆ V n t p := by
    unfold W
    split
    · exact inter_subset_left
    exact Subset.rfl
  have hW (n t p) (hm : p.2 ∈ 𝓝 p.1) : W n t p ∈ 𝓝 p.1 ∧ W n t p ⊆ p.2 := by
    refine ⟨?_, (hsub n t p).trans (hv n t p hm).2⟩
    unfold W
    split
    · exact inter_mem (hv n t p hm).1 ((ho n).mem_nhds ‹_›)
    exact (hv n t p hm).1
  obtain ⟨F, hf, hc, hp, hm⟩ := levelsBetween W hW (fun _ ↦ K)
    (fun _ M hM hcov ↦ hk.elim_finite_subcover M hM hcov)
  obtain ⟨hl, hbase⟩ := compactTree W hW
    (fun p h₁ h₂ ↦ hw p h₁ fun n ↦ (h₂ n).trans (hsub _ _ _)) F hf hp
  let L := ⋂ n, ⋃ t ∈ F n, region W n t
  let B := ⋃ n, region W n '' F n
  let Y := {y ∈ L | ∀ U ∈ 𝓝 y, ∃ D ∈ B, y ∈ D ∧ D ⊆ U}
  refine ⟨L, subset_iInter hc, ?_, hl, hbase, Y, fun _ h ↦ h.1, ?_,
    B, countable_iUnion fun n ↦ (hf n).countable.image _, ?_, fun _ h ↦ h.2⟩
  · intro x hx
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨t, ht, hx⟩ := mem_iUnion₂.mp (mem_iInter.mp hx (n + 1))
    rw [region] at hx
    unfold W at hx
    rw [ite_eq_left (mem_iInter.mp (hs (hm n t ht)) n)] at hx
    exact (interior_subset hx).2
  · intro x hx
    let D (n) := {t ∈ F n | x ∈ region W n t}
    have ha (n) : (D n).Nonempty := by
      obtain ⟨t, ht, ht'⟩ := mem_iUnion₂.mp (mem_iInter.mp hx n)
      exact ⟨t, ht, ht'⟩
    have hcut (n) (t) (ht : t ∈ D (n + 1)) : cut (Nat.le_succ n) t ∈ D n := by
      obtain ⟨hp', hm, he⟩ := hp n _ ht.1
      refine ⟨hp', ?_⟩
      rw [← he]
      exact (hW n (cut (Nat.le_succ n) t) _ hm).2 (interior_subset ht.2)
    obtain ⟨p, hb⟩ := branch D (fun n ↦ (hf n).subset fun _ ht ↦ ht.1) ha hcut
    have h₂ (n : ℕ) : (p n).2 ∈ 𝓝 (p n).1 := (hp n _ (hb (n + 1)).1).2.1
    have he (n : ℕ) : (p n).2 = region W n (fun i ↦ p i) := (hp n _ (hb (n + 1)).1).2.2
    have hx' (n : ℕ) : x ∈ (p n).2 := (he n).symm ▸ (hb n).2
    obtain ⟨y, hy, hu⟩ := hw p h₂ fun n ↦ by
      rw [he (n + 1), region]
      exact interior_subset.trans (hsub _ _ _)
    refine mem_saturation_iff.mpr ⟨y, ⟨?_, ?_⟩, specLE_iff_forall_isOpen.mpr ?_⟩
    · exact mem_iInter.mpr fun n ↦ mem_iUnion₂.mpr ⟨_, (hb n).1, (he n) ▸ hy n⟩
    · intro U hU
      obtain ⟨n, hn⟩ := hu U hU
      exact ⟨_, mem_iUnion.mpr ⟨n, _, (hb n).1, (he n).symm⟩, hy n, hn⟩
    intro U hU hyU
    obtain ⟨n, hn⟩ := hu U (hU.mem_nhds hyU)
    exact hn (hx' n)
  rintro U hu
  obtain ⟨n, t, _, rfl⟩ := mem_iUnion.mp hu
  cases n <;> simp [region]

/-- A compact set inside a Gδ is covered there by a compact set of
predecessors admitting a common countable family of ambient local bases. -/
theorem compact_predecessors (h : ConvergentlyStronglyChoquetSpace X)
    (hk : IsCompact K) (hg : IsGδ A) (hs : K ⊆ A) :
    ∃ Y ⊆ A, IsCompact Y ∧ K ⊆ saturation Y ∧ BasesAlong Y := by
  obtain ⟨L, hkl, ha, hl, -, Y, hy, hs, hb⟩ := h.compact_between_gdelta hk hg hs
  refine ⟨Y, hy.trans ha, isCompact_iff_finite_subcover.mpr ?_, hkl.trans hs, hb⟩
  intro ι U ho hc
  have hh : L ⊆ ⋃ i, U i := fun _ hx ↦ hs hx _ ⟨isOpen_iUnion ho, hc⟩
  obtain ⟨F, hF⟩ := hl.elim_finite_subcover U ho hh
  exact ⟨F, hy.trans hF⟩

end TopologyByExample.ConvergentlyStronglyChoquetSpace
