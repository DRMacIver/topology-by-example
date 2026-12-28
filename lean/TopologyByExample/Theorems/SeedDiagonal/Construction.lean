/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeedDiagonal.Diagonal

/-!
# Meeting large sets while controlling all continuous self-maps

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SeedDiagonal

open Cardinal BernsteinRecursion BooleanLipham

variable {G : Type} [AddCommGroup G]

variable {d : ℕ → G} {p : Index → Entry G} {a : Index}
  {A : Index → Set G} {R : Index → AddSubgroup G → Set G} {t : Index → Job}

variable [TopologicalSpace G] [T2Space G]

/-- An external task is met when its point is fresh over a small
subgroup containing the seed. -/
def Meets (d : ℕ → G) (H : AddSubgroup G) (R : Index → AddSubgroup G → Set G) : Prop :=
  ∀ r, ∃ B ≤ H, #B < 𝔠 ∧ (∀ n, d n ∈ B) ∧ ∃ x ∈ H, x ∉ B ∧ x ∈ R r B

omit [T2Space G] in
theorem dense_seed (hd : (total d p : Set G) ⊆ closure (range d)) : DenseRange (seed d p) := by
  rw [DenseRange, Subtype.dense_iff, ← range_comp]
  exact hd

omit [T2Space G] in
theorem Run.meets (hp : Run d A R t p) (ht : Repeats t) : Meets d (total d p) R := by
  intro r
  obtain ⟨a, ha, hx⟩ := hp.served ht r
  exact ⟨prior d p a, prior_le d p a, prior_small d p a,
    fun n ↦ AddSubgroup.subset_closure (.inl (mem_range_self n)),
    _, generator_mem d p a, ha, hx⟩

/-- The seed diagonalization. No weight bound on the ambient group is needed.
The seed only needs to be dense in the final subgroup. -/
theorem construct (hG : ∀ x : G, x + x = 0) (d : ℕ → G) (h : Tolerant A R) :
    ∃ H : AddSubgroup G, #H = 𝔠 ∧ (∀ n, d n ∈ H) ∧ Meets d H R ∧
      ((H : Set G) ⊆ closure (range d) → ∀ e : H → H, Continuous e → SmallShift e) := by
  obtain ⟨t, ht⟩ := schedule
  obtain ⟨p, hp⟩ := run_exists h d t
  exact ⟨total d p, hp.size ht, seed_mem d p, hp.meets ht,
    fun hd _ he ↦ hp.small_shift ht hG (dense_seed hd) he⟩

omit [TopologicalSpace G] [T2Space G] in
theorem tolerant_large (R : Index → AddSubgroup G → Set G)
    (hl : ∀ r (B : AddSubgroup G), #B < 𝔠 → 𝔠 ≤ #(R r B)) :
    Tolerant (fun _ ↦ univ) R := by
  intro a r B V hb hv
  let u := fun z : V × B ↦ z.1.val - z.2.val
  have h : #((B : Set G) ∪ range u : Set G) < 𝔠 := by
    refine (mk_union_le _ _).trans_lt
      (add_lt_of_lt aleph0_le_continuum hb (mk_range_le.trans_lt ?_))
    rw [mk_prod, lift_id, lift_id]
    exact mul_lt_of_lt aleph0_le_continuum hv hb
  obtain ⟨x, hx, hn⟩ := Set.not_subset.mp fun he : R r B ⊆ (B : Set G) ∪ range u ↦
    h.not_ge ((hl r B hb).trans (mk_le_mk_of_subset he))
  refine ⟨x, hx, fun he ↦ hn (.inl he), fun b hB ↦ ⟨fun he ↦ hn (.inr ?_), fun _ _ ↦ trivial⟩⟩
  exact ⟨(⟨_, he⟩, ⟨b, hB⟩), add_sub_cancel_right x b⟩

/-- One may ask for a subgroup meeting continuum many prescribed sets
of size at least continuum. -/
theorem meet_large (hG : ∀ x : G, x + x = 0) (d : ℕ → G) (hd : DenseRange d)
    (R : Index → Set G) (hl : ∀ r, 𝔠 ≤ #(R r)) :
    ∃ H : AddSubgroup G, #H = 𝔠 ∧ (∀ n, d n ∈ H) ∧
      (∀ r, ∃ x ∈ H, x ∈ R r) ∧ ∀ e : H → H, Continuous e → SmallShift e := by
  obtain ⟨H, hs, hD, hm, hh⟩ :=
    construct hG d (tolerant_large (fun r _ ↦ R r) fun r _ _ ↦ hl r)
  refine ⟨H, hs, hD, fun r ↦ ?_, hh fun x _ ↦ hd x⟩
  obtain ⟨_, _, _, _, x, hx, _, hr⟩ := hm r
  exact ⟨x, hx, hr⟩

end TopologyByExample.SeedDiagonal
