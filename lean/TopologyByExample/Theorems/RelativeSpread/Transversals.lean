/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RelativeSpread.Systems
public import TopologyByExample.Theorems.WayBelowUltrafilter
import Mathlib.Order.Filter.AtTopBot.CountablyGenerated

/-!
# Minimal closed transversals of limit sets

Consider a sequence and a countably generated filter below the tail filter.
A transversal meets the set of limits of each ultrafilter below that filter.
Compactness of each limit set allows us to minimize closed transversals and
to take lower bounds of directed families of size at most ℵ₁ under PFA.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal

universe u

namespace TopologyByExample.RelativeSpread

variable {X : Type u} [TopologicalSpace X] (f : ℕ → X)

/-- The limits of a sequence along an ultrafilter on the indices. -/
def limits (p : Ultrafilter ℕ) : Set X := {x | Filter.map f p.toFilter ≤ 𝓝 x}

/-- A closed set meeting every limit set above a prescribed family of tests. -/
def Transversal (F : Filter ℕ) (T : Set X) : Prop :=
  IsClosed T ∧ ∀ p : Ultrafilter ℕ, p.toFilter ≤ F → (limits f p ∩ T).Nonempty

/-- Conditions consist of a countably generated filter below the tail filter
and an inclusion-minimal closed transversal. -/
structure Condition where
  /-- Filter on the indices. -/
  F : Filter ℕ
  /-- The filter is proper. -/
  ne : F.NeBot
  /-- The filter is countably generated. -/
  cg : F.IsCountablyGenerated
  /-- The filter extends the tail filter. -/
  tail : F ≤ atTop
  /-- The closed transversal. -/
  T : Set X
  /-- Transversal property. -/
  hits : Transversal f F T
  /-- Minimality of the transversal. -/
  min : ∀ S ⊆ T, Transversal f F S → T ⊆ S

variable {f}

namespace Condition

instance : Preorder (Condition f) where
  le a b := a.F ≤ b.F ∧ a.T ⊆ b.T
  le_refl _ := ⟨le_rfl, Subset.rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, h.2.trans k.2⟩

variable (hk : ∀ p : Ultrafilter ℕ, IsCompact (limits f p))

include hk in
/-- Compactness of the limit sets makes intersections of directed families of
closed transversals into transversals. -/
theorem iInter {ι : Type*} [Nonempty ι] {F : Filter ℕ} {T : ι → Set X}
    (h : ∀ i, Transversal f F (T i)) (hd : Directed (· ⊇ ·) T) :
    Transversal f F (⋂ i, T i) := by
  refine ⟨isClosed_iInter fun i ↦ (h i).1, fun p hp ↦ ?_⟩
  rw [← not_disjoint_iff_nonempty_inter]
  intro hn
  obtain ⟨i, hi⟩ := (hk p).elim_directed_family_closed T (fun i ↦ (h i).1) hn hd
  exact not_disjoint_iff_nonempty_inter.mpr ((h i).2 p hp) hi

include hk in
/-- Minimize a closed transversal. -/
theorem shrink (F : Filter ℕ) [F.NeBot] [F.IsCountablyGenerated] (hf : F ≤ atTop)
    {T : Set X} (ht : Transversal f F T) : ∃ c : Condition f, c.F = F ∧ c.T ⊆ T := by
  let A := {U | Transversal f F U}
  have h (C : Set (Set X)) (hC : C ⊆ A) (hd : IsChain (· ⊇ ·) C) (hn : C.Nonempty) :
      ∃ V ∈ A, ∀ U ∈ C, V ⊆ U := by
    have : Nonempty C := hn.to_subtype
    refine ⟨⋂₀ C, ?_, fun _ hu ↦ sInter_subset_of_mem hu⟩
    rw [sInter_eq_iInter]
    exact iInter hk (fun U : C ↦ hC U.property) hd.directedOn.directed_val
  obtain ⟨V, hv, hm⟩ := zorn_superset_nonempty A (fun C hc hd ↦ h C hc hd.symm) T ht
  exact ⟨⟨F, inferInstance, inferInstance, hf, V, hm.prop, fun _ hsub htr ↦ hm.2 htr hsub⟩,
    rfl, hv⟩

include hk in
/-- A relatively compact sequence admits at least one condition. -/
theorem exists_of_wayBelow (hw : WayBelowOpen (range f) univ) : Nonempty (Condition f) := by
  have ht : Transversal f atTop univ := by
    refine ⟨isClosed_univ, fun p _ ↦ ?_⟩
    obtain ⟨x, hx, h⟩ := hw.ultrafilter (p := Ultrafilter.map f p)
      (show f ⁻¹' range f ∈ p from mem_of_superset univ_mem fun n _ ↦ mem_range_self n)
    exact ⟨x, h, hx⟩
  obtain ⟨c, -⟩ := shrink hk atTop le_rfl ht
  exact ⟨c⟩

open SetTheory CardinalCharacteristics

/-- The union of the bases has size at most ℵ₁. An infinite pseudointersection
therefore gives a common countably generated refinement. -/
private theorem finer (hp : PFA) {J : Type} [Nonempty J] (hJ : #J ≤ ℵ₁)
    (C : J → Condition f) (hd : Directed (· ≥ ·) C) :
    ∃ G : Filter ℕ, G.NeBot ∧ G.IsCountablyGenerated ∧ ∀ j, G ≤ (C j).F := by
  let H := ⨅ j, (C j).F
  have hF (j) : H ≤ (C j).F := iInf_le _ j
  have hh : Directed (· ≥ ·) (fun j ↦ (C j).F) := by
    intro i j
    obtain ⟨k, hi, hj⟩ := hd i j
    exact ⟨k, hi.1, hj.1⟩
  have hne : H.NeBot := iInf_neBot_of_directed' hh fun j ↦ (C j).ne
  have ht : H ≤ cofinite := by
    let a := Classical.arbitrary J
    rw [Nat.cofinite_eq_atTop]
    exact (hF a).trans (C a).tail
  have : ∀ j, (C j).F.IsCountablyGenerated := fun j ↦ (C j).cg
  choose B hB using fun j ↦ (C j).F.exists_antitone_basis
  let M := range fun j : J × ℕ ↦ B j.1 j.2
  have hs : HasSFIP M := by
    intro D hD
    have hm : (⋂ s ∈ D, s) ∈ H := by
      refine (biInter_finset_mem D).mpr fun s hs ↦ ?_
      obtain ⟨j, rfl⟩ := hD hs
      exact hF _ ((hB j.1).mem j.2)
    exact cofinite_inf_principal_neBot_iff.mp (hne.mono (le_inf ht (le_principal_iff.mpr hm)))
  have hsize : #M ≤ ℵ₁ := by
    refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_mul' hJ aleph0_lt_aleph_one.le).trans (mul_eq_self aleph0_lt_aleph_one.le).le
  obtain ⟨D, hD, hd⟩ := hasPseudoIntersection_of_maAlephOne
    (martinsAxiomKappa_alephOne_of_pfa hp) hs hsize
  refine ⟨cofinite ⊓ 𝓟 D, hD.cofinite_inf_principal_neBot, ?_, fun j U hu ↦ ?_⟩
  · rw [Nat.cofinite_eq_atTop]
    infer_instance
  obtain ⟨n, -, hn⟩ := (hB j).toHasBasis.mem_iff.mp hu
  have hm : (D \ B j n)ᶜ ∈ cofinite := (hd _ ⟨(j, n), rfl⟩).compl_mem_cofinite
  filter_upwards [mem_inf_of_left hm, mem_inf_of_right (mem_principal_self D)] with k hk hkd
  exact hn <| not_not.mp fun he ↦ hk ⟨hkd, he⟩

include hk in
/-- Lower bounds for directed families of at most ℵ₁ conditions. -/
theorem lower (hp : PFA) {J : Type} [Nonempty J] (hJ : #J ≤ ℵ₁)
    (C : J → Condition f) (hd : Directed (· ≥ ·) C) : ∃ c, ∀ j, c ≤ C j := by
  obtain ⟨G, hne, hcg, hG⟩ := finer hp hJ C hd
  have ht : Transversal f G (⋂ j, (C j).T) := by
    refine iInter hk (fun j ↦ ⟨(C j).hits.1,
      fun p hp ↦ (C j).hits.2 p (hp.trans (hG j))⟩) ?_
    intro i j
    obtain ⟨k, hi, hj⟩ := hd i j
    exact ⟨k, hi.2, hj.2⟩
  let a := Classical.arbitrary J
  obtain ⟨c, hf, hs⟩ := shrink hk G ((hG a).trans (C a).tail) ht
  exact ⟨c, fun j ↦ ⟨hf.le.trans (hG j), hs.trans (iInter_subset _ j)⟩⟩

/-- Compact point closures give a minimal point in every transversal. -/
theorem nonempty (hc : ∀ x : X, IsCompact (closure ({x} : Set X))) (c : Condition f) :
    ∃ x ∈ c.T, ∀ y ∈ closure ({x} : Set X), x ∈ closure ({y} : Set X) := by
  have : c.F.NeBot := c.ne
  obtain ⟨x, -, hx⟩ := c.hits.2 _ (Ultrafilter.of_le c.F)
  let A := closure ({x} : Set X)
  have : CompactSpace A := isCompact_iff_compactSpace.mp (hc x)
  have : Nonempty A := ⟨⟨x, subset_closure rfl⟩⟩
  obtain ⟨K, -, ⟨m, hm⟩, hK, hmin⟩ :=
    (isClosed_univ (X := A)).exists_minimal_nonempty_closed_subset univ_nonempty
  have hclosed : IsClosed (Subtype.val '' K) :=
    isClosed_closure.isClosedEmbedding_subtypeVal.isClosedMap K hK
  refine ⟨m.val, closure_minimal (singleton_subset_iff.mpr hx) c.hits.1 m.property, fun y hy ↦ ?_⟩
  obtain ⟨z, hz, rfl⟩ := closure_minimal
    (singleton_subset_iff.mpr (mem_image_of_mem Subtype.val hm)) hclosed hy
  have he := hmin (K ∩ Subtype.val ⁻¹' closure ({z.val} : Set X)) inter_subset_left
    ⟨z, hz, subset_closure rfl⟩ (hK.inter (isClosed_closure.preimage continuous_subtypeVal))
  exact (he.symm.subset hm).2

end Condition

end TopologyByExample.RelativeSpread
