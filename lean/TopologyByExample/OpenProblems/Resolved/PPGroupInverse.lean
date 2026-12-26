/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# Recovering inverses from clusters of open sets

Consider a shrinking sequence of open identity neighborhoods Vₙ. Assume
any sequence of nonempty open subsets of the Vₙ has a cluster point.
If successive squares and closures shrink into their predecessors,
then H = ⋂ Vₙ is stable under taking inverses.

For h ∈ H and W a small identity neighborhood, take a cluster point z
of the sets Vₙ ∩ hⁿW. Choose m and v,t ∈ W with hᵐv = zt. Only now
choose n > m with hⁿu = ztw t⁻¹ for some u,w ∈ W. Then
h⁻¹vw = hⁿ⁻ᵐ⁻¹ut. The left side is close to h⁻¹, while the right side
belongs to HWW. The order of choices allows conjugation by a fixed
element, without commutativity or continuity of inversion.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.PPGroup

variable {G : Type} [Group G] [TopologicalSpace G] [ContinuousMul G]

private theorem recurrence (h : G) (W : Set G) (hw : IsOpen W) (he : (1 : G) ∈ W)
    {O : ℕ → Set G}
    (approx : ∀ n, ∀ x ∈ O n, (h ^ n)⁻¹ * x ∈ W)
    {z : G} (hz : ∀ S : Set G, IsOpen S → z ∈ S →
      {n : ℕ | (S ∩ O n).Nonempty}.Infinite) :
    ∃ v ∈ W, ∃ w ∈ W, ∃ k : ℕ, ∃ u ∈ W, ∃ t ∈ W, h⁻¹ * v * w = h ^ k * u * t := by
  have hc : Continuous (fun a ↦ z⁻¹ * a) := continuous_const.mul continuous_id
  obtain ⟨m, x, ht, hx⟩ := (hz _ (hw.preimage hc) (by simpa using he)).nonempty
  let t := z⁻¹ * x
  let v := (h ^ m)⁻¹ * x
  have hm : h ^ m * v = z * t := by simp [v, t]
  have hc' : Continuous (fun a ↦ t⁻¹ * (z⁻¹ * a) * t) :=
    (continuous_const.mul hc).mul continuous_const
  obtain ⟨n, ⟨y, hw', hy⟩, hmn⟩ :=
    (hz _ (hw.preimage hc') (by simpa using he)).exists_gt m
  let u := (h ^ n)⁻¹ * y
  let w := t⁻¹ * (z⁻¹ * y) * t
  refine ⟨v, approx m x hx, w, hw', n - (m + 1), u, approx n y hy, t, ht, ?_⟩
  apply mul_left_cancel (a := h ^ (m + 1))
  calc
    _ = h ^ m * v * w := by simp [pow_succ, mul_assoc]
    _ = y * t := by rw [hm]; simp [w, mul_assoc]
    _ = h ^ (m + 1) * (h ^ (n - (m + 1)) * u * t) := by
      rw [← mul_assoc (h ^ (m + 1)) _ t, ← mul_assoc (h ^ (m + 1)) _ u,
        ← pow_add, Nat.add_sub_of_le hmn]
      simp [u]

/-- One-sided neighborhoods with the stated clustering property
yield an intersection closed under inversion. -/
public theorem inverse {V : ℕ → Set G} (hv : ∀ n, IsOpen (V n) ∧ (1 : G) ∈ V n)
    (hcl : ∀ n, closure (V (n + 1)) ⊆ V n)
    (hm : ∀ n, ∀ a ∈ V (n + 1), ∀ b ∈ V (n + 1), a * b ∈ V n)
    (cluster : ∀ O : ℕ → Set G, (∀ n, IsOpen (O n) ∧ (O n).Nonempty ∧ O n ⊆ V n) →
      ∃ z : G, ∀ S : Set G, IsOpen S → z ∈ S → {n : ℕ | (S ∩ O n).Nonempty}.Infinite)
    (h : G) (hh : h ∈ ⋂ n, V n) : h⁻¹ ∈ ⋂ n, V n := by
  have pow (k : ℕ) : ∀ n, h ^ k ∈ V n := by
    induction k with
    | zero => intro n; simpa using (hv n).2
    | succ k ih =>
      intro n
      rw [pow_succ]
      exact hm n _ (ih _) _ (mem_iInter.mp hh _)
  refine mem_iInter.mpr fun n ↦ hcl n (mem_closure_iff.mpr ?_)
  intro R hR he
  have hc : Continuous (fun p : G × G ↦ h⁻¹ * p.1 * p.2) :=
    (continuous_const.mul continuous_fst).mul continuous_snd
  obtain ⟨P, T, hp, h1, ht, h2, hpt⟩ := mem_nhds_prod_iff'.mp
    (hc.continuousAt (x := ((1 : G), (1 : G))) (hR.mem_nhds (by simpa using he)))
  let W := P ∩ T ∩ V (n + 3)
  have hw : IsOpen W := (hp.inter ht).inter (hv _).1
  have he' : (1 : G) ∈ W := ⟨⟨h1, h2⟩, (hv _).2⟩
  let O (k : ℕ) := V k ∩ (fun a ↦ (h ^ k)⁻¹ * a) ⁻¹' W
  obtain ⟨z, hz⟩ := cluster O fun k ↦
    ⟨(hv _).1.inter (hw.preimage (continuous_const.mul continuous_id)),
      ⟨h ^ k, pow k k, by simpa using he'⟩, inter_subset_left⟩
  obtain ⟨v, hv', w, hw', k, u, hu, t, ht', eq⟩ :=
    recurrence h W hw he' (O := O) (fun _ _ hx ↦ hx.2) hz
  refine ⟨h⁻¹ * v * w, hpt (a := (v, w)) ⟨hv'.1.1, hw'.1.2⟩, ?_⟩
  rw [eq, mul_assoc]
  exact hm (n + 1) _ (pow k _) _ (hm (n + 2) _ hu.2 _ ht'.2)

end TopologyByExample.OpenProblems.Resolved.PPGroup
