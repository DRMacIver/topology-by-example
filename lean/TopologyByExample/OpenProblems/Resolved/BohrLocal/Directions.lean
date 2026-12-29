/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Probes

/-!
# Directions for a combinatorial line

Assign a tuple of characters to each coordinate of a finite cube so
that the sum over any nonempty set of coordinates detects the map
on all subgroups up to the given index bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {f : D → E}

theorem Active.directions (h : Active f) (n : ℕ) (L : AddSubgroup (Dual E))
    (ho : IsOpen (L : Set (Dual E))) (I : Type) [Finite I] :
    ∃ b : I → Fin n → Dual E, (∀ i j, b i j ∈ L) ∧
      ∀ S : Finset I, S.Nonempty → Detect f n (∑ i ∈ S, b i) := by
  classical
  let := Fintype.ofFinite I
  suffices aux : ∀ T : Finset I, ∃ b : I → Fin n → Dual E, (∀ i j, b i j ∈ L) ∧
      ∀ S ⊆ T, S.Nonempty → Detect f n (∑ i ∈ S, b i) by
    obtain ⟨b, hb, he⟩ := aux Finset.univ
    exact ⟨b, hb, fun S ↦ he S (Finset.subset_univ S)⟩
  intro T
  induction T using Finset.induction_on with
  | empty =>
    refine ⟨0, fun _ _ ↦ L.zero_mem, fun S hs hn ↦ ?_⟩
    exact (Finset.not_nonempty_empty (Finset.subset_empty.mp hs ▸ hn)).elim
  | @insert a T ha ih =>
    obtain ⟨b, hb, hd⟩ := ih
    obtain ⟨x, hx, he⟩ := h.probes ho ⟨0, L.zero_mem⟩ n
      (fun S : T.powerset ↦ ∑ i ∈ S.val, b i)
    let c := Function.update b a x
    have heq (S : Finset I) (hs : S ⊆ T) : ∑ i ∈ S, c i = ∑ i ∈ S, b i := by
      refine Finset.sum_congr rfl fun i hi ↦ Function.update_of_ne ?_ _ _
      exact fun h ↦ ha (h ▸ hs hi)
    refine ⟨c, fun i j ↦ ?_, fun S hs hn ↦ ?_⟩
    · by_cases hi : i = a
      · simpa [hi, c] using hx j
      simpa [hi, c] using hb i j
    by_cases hm : a ∈ S
    · have ht : S.erase a ⊆ T := fun i hi ↦
        (Finset.mem_insert.mp (hs (Finset.mem_erase.mp hi).2)).resolve_left
          (Finset.mem_erase.mp hi).1
      rw [← Finset.add_sum_erase S c hm, heq _ ht, show c a = x from Function.update_self ..]
      exact he ⟨S.erase a, Finset.mem_powerset.mpr ht⟩
    have ht : S ⊆ T := fun i hi ↦
      (Finset.mem_insert.mp (hs hi)).resolve_left (fun e ↦ hm (e ▸ hi))
    rw [heq _ ht]
    exact hd S ht hn

theorem window {N : ℕ} [NeZero N] (hE : ∀ x : E, N • x = 0) {U : Set (Dual E)}
    (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ a : Dual E, ∃ L : AddSubgroup (Dual E), IsOpen (L : Set (Dual E)) ∧
      ∀ b ∈ L, a + b ∈ U := by
  obtain ⟨a, ha⟩ := hn
  have hm := ho.mem_nhds ha
  rw [(BohrRetract.closedEmbedding E).isEmbedding.isInducing.nhds_eq_comap] at hm
  obtain ⟨V, hv, he⟩ := Filter.mem_comap.mp hm
  rw [nhds_pi] at hv
  obtain ⟨S, hs, W, hw, hsub⟩ := Filter.mem_pi.mp hv
  let q : Dual E →+ (S → UnitAddCircle) := {
    toFun := fun ψ d ↦ ψ d.val
    map_zero' := rfl
    map_add' _ _ := rfl }
  have : Finite S := hs.to_subtype
  refine ⟨a, q.ker, ?_, fun b hb ↦ he (hsub ?_)⟩
  · rw [isOpen_iff_mem_nhds]
    intro b hb
    have h : ∀ᶠ c in 𝓝 b, ∀ i : S, c i.val = b i.val :=
      Filter.eventually_all.mpr fun i ↦ eval_fixed hE i.val b
    exact h.mono fun c hc ↦ (show q c = 0 from (show q c = q b from funext hc).trans hb)
  intro x hx
  have hz : b x = 0 := congrFun (show q b = 0 from hb) ⟨x, hx⟩
  change a x + b x ∈ W x
  rw [hz, add_zero]
  exact mem_of_mem_nhds (hw x)

end TopologyByExample.OpenProblems.Resolved.BohrLocal
