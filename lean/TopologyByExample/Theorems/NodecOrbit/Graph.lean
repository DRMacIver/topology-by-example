/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrbit.Shell

/-!
# Closed discrete tail relations in pairs of refinements

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open RigidTraces (Branch Free)
open BooleanLuzin

/-- From coordinate k on, the second label is the d-fold shift of
the first. -/
def relation (S : Set Branch) (r s : Free) (d k : ℕ) : Set (Lift r S × Lift s S) :=
  {z | ∀ n ≥ k, project z.1 (n + d) = project z.2 n}

theorem closed_relation (S : Set Branch) (r s : Free) (d k : ℕ) :
    IsClosed (relation S r s d k) := by
  rw [relation, ofPred_forall]
  refine isClosed_iInter fun n ↦ ?_
  rw [ofPred_forall]
  exact isClosed_iInter fun _ ↦ isClosed_eq
    ((continuous_apply _).comp (continuous_project.comp continuous_fst))
    ((continuous_apply _).comp (continuous_project.comp continuous_snd))

variable {S : Set Branch} {r s : Free} {d k : ℕ}

theorem in_relation {z w : Lift r S × Lift s S} (hz : z ∈ relation S r s d k)
    (hw : w ∈ relation S r s d k) {m : ℕ} (hm : k ≤ m) :
    project z.1 (m + d) = project w.1 (m + d) ↔ project z.2 m = project w.2 m := by
  rw [hz m hm, hw m hm]

/-- In a sufficiently small rectangle, first differences in the two
coordinates would have to be offset by d. -/
theorem unique {z w : Lift r S × Lift s S} (hz : z ∈ relation S r s d k)
    (hw : w ∈ relation S r s d k) {A B : Set ℕ}
    (ha : ∀ n ∈ A, k + d ≤ n) (hb : ∀ n ∈ B, k ≤ n)
    (he : ∀ n ∈ B, n + d ∉ A) (hu : w.1 ∈ gate z.1 A) (hv : w.2 ∈ gate z.2 B) : z = w := by
  by_cases hx : z.1 = w.1
  · apply Prod.ext hx
    by_contra hy
    obtain ⟨m, hm, h⟩ := gate_diff hv hy
    exact h.differ ((in_relation hz hw (hb m hm)).mp (by rw [hx]))
  obtain ⟨n, hn, h⟩ := gate_diff hu hx
  have hle := ha n hn
  have he' : project z.2 (n - d) ≠ project w.2 (n - d) := by
    intro heq
    have h' := (in_relation hz hw (show k ≤ n - d by omega)).mpr heq
    rw [Nat.sub_add_cancel (show d ≤ n by omega)] at h'
    exact h.differ h'
  have hy : z.2 ≠ w.2 := fun e ↦ he' (by rw [e])
  obtain ⟨m, hm, h'⟩ := gate_diff hv hy
  rcases lt_trichotomy (m + d) n with hl | hm' | hl
  · exact (h'.differ ((in_relation hz hw (hb m hm)).mp (h.agree _ hl))).elim
  · exact (he m hm (hm'.symm ▸ hn)).elim
  exact (he' (h'.agree _ (by omega))).elim

/-- Equal parity choices separate the shifted graph. Opposite choices
separate the diagonal. The same argument works beyond any finite
initial segments. For equal ultrafilters the shifted graph always works. -/
theorem closed_discrete_relations (S : Set Branch) (r s : Free) :
    ∃ d ≤ 1, (r = s → d = 1) ∧
      ∀ k, IsClosed (relation S r s d k) ∧ IsDiscrete (relation S r s d k) := by
  obtain ⟨a, ha, hr⟩ := parity r
  obtain ⟨b, hb, hs⟩ := parity s
  let d : ℕ := if a = b then 1 else 0
  have heq : r = s → d = 1 := by
    intro h
    have hs' : {n : ℕ | n % 2 = b} ∈ r.val := by
      rw [h]
      exact hs
    have hm : {n : ℕ | n % 2 = a} ∩ {n : ℕ | n % 2 = b} ∈ r.val := inter_mem hr hs'
    obtain ⟨n, hn, hn'⟩ := Ultrafilter.nonempty_of_mem hm
    change n % 2 = a at hn
    change n % 2 = b at hn'
    exact ite_eq_left (hn.symm.trans hn')
  refine ⟨d, by unfold d; split <;> decide, heq, fun k ↦ ⟨closed_relation S r s d k, ?_⟩⟩
  let A := {n : ℕ | n % 2 = a} ∩ Ici (k + d)
  let B := {n : ℕ | n % 2 = b} ∩ Ici k
  have hA : A ∈ r.val := inter_mem hr (r.property (Ici_mem_atTop _))
  have hB : B ∈ s.val := inter_mem hs (s.property (Ici_mem_atTop _))
  have he : ∀ n ∈ B, n + d ∉ A := by
    rintro n ⟨hn, -⟩ ⟨hn', -⟩
    change n % 2 = b at hn
    change (n + d) % 2 = a at hn'
    unfold d at hn'
    split at hn' <;> omega
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun z hz ↦
    ⟨_, (open_gate z.1 A).prod (open_gate z.2 B), ?_⟩
  refine Subset.antisymm (fun w hw ↦ (unique (A := A) (B := B) hz hw.2
    (fun _ h ↦ h.2) (fun _ h ↦ h.2) he hw.1.1 hw.1.2).symm) ?_
  exact singleton_subset_iff.mpr ⟨⟨mem_gate _ hA, mem_gate _ hB⟩, hz⟩

theorem discrete_relations (S : Set Branch) (r s : Free) :
    ∃ d ≤ 1, ∀ k, IsDiscrete (relation S r s d k) := by
  obtain ⟨d, hd, -, h⟩ := closed_discrete_relations S r s
  exact ⟨d, hd, fun k ↦ (h k).2⟩

end TopologyByExample.NodecOrbit
