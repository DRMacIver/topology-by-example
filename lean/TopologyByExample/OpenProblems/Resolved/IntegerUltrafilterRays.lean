/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# Integer rays in the two ultrafilter topologies

The catalogue reports the integer counterexample for both questions. One closed
order ray from zero belongs to the ultrafilter. Since it is a submonoid it is open
in the generated topology. Continuity of inversion would make its opposite open too,
isolating the identity, although all its neighbourhoods belong to the free ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.IntegerUltrafilterRays

open ArhangelskiiTkachenkoGroups1

private abbrev G := Multiplicative ℤ

private theorem large (p : Ultrafilter G) (s : Set G)
    (hs : @IsOpen G (ultrafilterLeftTopology p) s) (h : 1 ∈ s) : s ∈ p := by
  change GenerateOpen _ s at hs
  induction hs with
  | basic s hs => simpa using hs 1 h
  | univ => exact univ_mem
  | inter s t _ _ ih jh => exact inter_mem (ih h.1) (jh h.2)
  | sUnion S _ ih =>
    obtain ⟨t, ht, h1⟩ := mem_sUnion.mp h
    exact Filter.mem_of_superset (ih t ht h1) (subset_sUnion_of_mem ht)

private theorem obstruction (p : Ultrafilter G) (hp : ∀ g, p ≠ pure g)
    (ht : @IsTopologicalGroup G (ultrafilterLeftTopology p) _) : False := by
  let _ := ultrafilterLeftTopology p
  have aux (A : Set G) (hA : A ∈ p) (ha : 1 ∈ A)
      (hc : ∀ a ∈ A, ∀ b ∈ A, a * b ∈ A)
      (hz : ∀ a ∈ A, a⁻¹ ∈ A → a = 1) : False := by
    have ho : IsOpen A := GenerateOpen.basic _ fun a h ↦
      Filter.mem_of_superset hA (fun b hb ↦ hc a h b hb)
    have hm := large p _ (ho.inter (ho.preimage continuous_inv))
      ⟨ha, show (1 : G)⁻¹ ∈ A by simpa⟩
    apply hp 1
    symm
    apply Ultrafilter.eq_of_le
    intro B hB
    have hm' := Filter.nonempty_of_mem (inter_mem hm hB)
    obtain ⟨a, ⟨h1, h2⟩, h3⟩ := hm'
    exact hz a h1 h2 ▸ h3
  rcases p.mem_or_compl_mem (Ici (1 : G)) with h | h
  · exact aux _ h (by simp) (fun a hu b hv ↦
      show (0 : ℤ) ≤ a.toAdd + b.toAdd from add_nonneg hu hv)
      fun a hu hv ↦ by
        change 0 ≤ a.toAdd at hu
        change 0 ≤ -a.toAdd at hv
        change a.toAdd = 0
        omega
  · have h' : Iic (1 : G) ∈ p :=
      Filter.mem_of_superset h fun a hx ↦ by
        change ¬ 0 ≤ a.toAdd at hx
        exact show a.toAdd ≤ 0 from (lt_of_not_ge hx).le
    exact aux _ h' (by simp) (fun a hu b hv ↦
      show a.toAdd + b.toAdd ≤ (0 : ℤ) from add_nonpos hu hv)
      fun a hu hv ↦ by
        change a.toAdd ≤ 0 at hu
        change -a.toAdd ≤ 0 at hv
        change a.toAdd = 0
        omega

/-- TBE-OP-3221. No free ultrafilter on the integers gives the left topology a group law. -/
public theorem left : ¬ At223IdempotentLeftUltrafilterTopologyIsGroup := by
  intro h
  obtain ⟨p, hp, _, ht, _⟩ := h G inferInstance
  exact obstruction p hp ht

/-- TBE-OP-3550. Commutativity identifies the two generated topologies. -/
public theorem right : ¬ At223IdempotentRightUltrafilterTopologyIsGroup := by
  intro h
  obtain ⟨p, hp, _, ht, _⟩ := h G inferInstance
  have he : ultrafilterRightTopology p = ultrafilterLeftTopology p := by
    unfold ultrafilterRightTopology ultrafilterLeftTopology
    simp_rw [mul_comm]
  exact obstruction p hp (he ▸ ht)

end TopologyByExample.OpenProblems.Resolved.IntegerUltrafilterRays
