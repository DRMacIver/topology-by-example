/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.Spaces.LexicographicSquare
import Mathlib.Data.Fintype.Order
import Mathlib.Topology.Order.MonotoneContinuity
import Mathlib.Topology.Order.Separable

/-!
# TBE-OP-4722: a nonseparable GO-space with a dense Lindelöf subspace off the diagonal

We prove `disproved : ¬ BennettLutzerGODenseLindelofOffDiagonal`, the first part of Bennett and
Lutzer's Question 11 in *Open Problems in Topology II* (Ch. 1, p. 5): a GO-space `X` such that
`X² \ Δ` has a dense Lindelöf subspace need not be separable.

The example is the lexicographic product `[0, 1] ×ₗ {0, 1, 2}` with its order topology, a compact
LOTS. Each middle point `(t, 1)` is isolated, so the space is not separable. Let `π` be the
projection to `[0, 1]`. The pairs `(x, y)` with `π x ≠ π y` form a σ-compact set (the union of the
compact sets `|π x - π y| ≥ 1 / (n + 1)`); adding the finitely many distinct pairs in the fibres
over `0` and `1` gives a σ-compact, hence Lindelöf, subspace of `X² \ Δ`. It is dense: if an open
rectangle around a pair of distinct points misses it, `π` is constant on both sides with an interior
value `t`, and only the isolated point `(t, 1)` has a neighbourhood inside its fibre, so both points
would equal `(t, 1)`. The answer is elementary for the question as printed; the second part of the
question, about Souslin spaces, is not addressed.

The example and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was found; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

open Set Topology TopologicalSpace Prod.Lex

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4722

private abbrev Arrow := unitInterval ×ₗ Fin 3

private instance : TopologicalSpace Arrow := Preorder.topology _
private instance : OrderTopology Arrow := ⟨rfl⟩

private abbrev base (p : Arrow) : unitInterval := (ofLex p).1

private theorem continuous_base : Continuous base :=
  monotone_fst_ofLex.continuous_of_surjective fun x ↦ ⟨toLex (x, 0), rfl⟩

private abbrev Off := {p : Arrow × Arrow // p.1 ≠ p.2}

private def different : Set (Arrow × Arrow) := {p | base p.1 ≠ base p.2}

private def ends : Set (Arrow × Arrow) :=
  {p | p.1 ≠ p.2 ∧ base p.1 = base p.2 ∧ (base p.1 = 0 ∨ base p.1 = 1)}

private def witness : Set Off := Subtype.val ⁻¹' (different ∪ ends)

private theorem sigmaCompact_different : IsSigmaCompact different := by
  let d (p : Arrow × Arrow) := dist (base p.1) (base p.2)
  have hd : Continuous d :=
    (continuous_base.comp continuous_fst).dist (continuous_base.comp continuous_snd)
  let K (n : ℕ) : Set (Arrow × Arrow) := {p | 1 / (n + 1 : ℝ) ≤ d p}
  have hK (n) : IsCompact (K n) := (isClosed_le continuous_const hd).isCompact
  refine ⟨K, hK, ?_⟩
  ext p
  simp only [mem_iUnion, K, different, mem_ofPred_eq]
  constructor
  · rintro ⟨n, hn⟩
    exact dist_pos.mp (lt_of_lt_of_le (by positivity) hn)
  · intro hp
    exact (exists_nat_one_div_lt (dist_pos.mpr hp)).imp fun _ hn ↦ hn.le

private theorem finite_ends : ends.Finite := by
  let points (t : unitInterval) : Set Arrow := range fun i : Fin 3 ↦ toLex (t, i)
  have hpoints (t) : (points t).Finite := finite_range _
  let E := points 0 ∪ points 1
  have hE : E.Finite := (hpoints 0).union (hpoints 1)
  apply (hE.prod hE).subset
  rintro ⟨x, y⟩ ⟨_, hxy, h | h⟩
  · exact ⟨Or.inl ⟨_, Prod.ext (by exact h.symm) rfl⟩,
      Or.inl ⟨_, Prod.ext (by exact h.symm.trans hxy) rfl⟩⟩
  · exact ⟨Or.inr ⟨_, Prod.ext (by exact h.symm) rfl⟩,
      Or.inr ⟨_, Prod.ext (by exact h.symm.trans hxy) rfl⟩⟩

private theorem lindelof_witness : LindelofSpace witness := by
  have sub : different ∪ ends ⊆ {p : Arrow × Arrow | p.1 ≠ p.2} := by
    rintro p (h | h)
    · exact fun e ↦ h (congrArg base e)
    · exact h.1
  have hr : different ∪ ends ⊆ range (Subtype.val : Off → Arrow × Arrow) :=
    fun {p} hp ↦ ⟨⟨p, sub hp⟩, rfl⟩
  have : SigmaCompactSpace witness := by
    apply isSigmaCompact_iff_sigmaCompactSpace.mp
    rw [Subtype.isSigmaCompact_iff, witness, image_preimage_eq_inter_range, inter_eq_left.mpr hr]
    obtain ⟨K, hK, hcov⟩ := sigmaCompact_different
    exact ⟨fun n ↦ K n ∪ ends, fun n ↦ (hK n).union finite_ends.isCompact,
      by rw [← iUnion_union, hcov]⟩
  infer_instance

private theorem middle_of_constant {p : Arrow} {U : Set Arrow} (hU : U ∈ 𝓝 p)
    (h0 : 0 < base p) (h1 : base p < 1) (hc : ∀ q ∈ U, base q = base p) :
    (ofLex p).2 = 1 := by
  obtain ⟨⟨x, i⟩, rfl⟩ := toLex.surjective p
  change i = 1
  fin_cases i
  · obtain ⟨l, hl, hsub⟩ := exists_Ioc_subset_of_mem_nhds hU
      ⟨toLex (0, 0), toLex_lt_toLex.mpr (Or.inl h0)⟩
    have hleft : base l < x := (lt_iff.mp hl).resolve_right (by simp)
    obtain ⟨z, hlz, hzx⟩ := exists_between hleft
    have hm : toLex (z, (0 : Fin 3)) ∈ U :=
      hsub ⟨lt_iff.mpr (Or.inl hlz), (toLex_lt_toLex.mpr (Or.inl hzx)).le⟩
    exact (hzx.ne (hc _ hm)).elim
  · rfl
  · obtain ⟨r, hr, hsub⟩ := exists_Ico_subset_of_mem_nhds hU
      ⟨toLex (1, 2), toLex_lt_toLex.mpr (Or.inl h1)⟩
    have hright : x < base r := (lt_iff.mp hr).resolve_right (by
      rintro ⟨_, hi⟩
      exact (not_lt_of_ge (Fin.le_last _)) hi)
    obtain ⟨z, hxz, hzr⟩ := exists_between hright
    have hm : toLex (z, (0 : Fin 3)) ∈ U :=
      hsub ⟨(toLex_lt_toLex.mpr (Or.inl hxz)).le, lt_iff.mpr (Or.inl hzr)⟩
    exact (hxz.ne' (hc _ hm)).elim

private theorem dense_witness : Dense witness := by
  apply dense_iff_inter_open.mpr
  rintro O hO ⟨⟨⟨x, y⟩, hxy⟩, hp⟩
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hO
  obtain ⟨U, V, hU, hV, hx, hy, hsub⟩ := isOpen_prod_iff.mp hW x y hp
  by_contra hn
  have miss {a b : Arrow} (ha : a ∈ U) (hb : b ∈ V) (hab : a ≠ b) :
      (a, b) ∉ different ∪ ends := fun hd ↦ hn ⟨⟨(a, b), hab⟩, hsub ⟨ha, hb⟩, hd⟩
  have same {a b : Arrow} (ha : a ∈ U) (hb : b ∈ V) : base a = base b := by
    by_contra h
    exact miss ha hb (fun e ↦ h (congrArg base e)) (Or.inl h)
  have he := same hx hy
  have interior : base x ≠ 0 ∧ base x ≠ 1 := by
    constructor <;> intro h
    · exact miss hx hy hxy (Or.inr ⟨hxy, he, Or.inl h⟩)
    · exact miss hx hy hxy (Or.inr ⟨hxy, he, Or.inr h⟩)
  have h0 : 0 < base x := lt_of_le_of_ne unitInterval.nonneg' interior.1.symm
  have h1 : base x < 1 := lt_of_le_of_ne unitInterval.le_one' interior.2
  have mx := middle_of_constant (hU.mem_nhds hx) h0 h1 fun a ha ↦ (same ha hy).trans he.symm
  have my := middle_of_constant (hV.mem_nhds hy) (he ▸ h0) (he ▸ h1)
    fun b hb ↦ (same hx hb).symm.trans he
  exact hxy (ofLex.injective (Prod.ext he (mx.trans my.symm)))

/-- The triple arrow is a nonseparable ordered space with a dense Lindelöf subspace
in the complement of the diagonal of its square. -/
public theorem disproved : ¬ GeneralAndOrdered.BennettLutzerGODenseLindelofOffDiagonal := by
  intro h
  have hgo : IsGOSpace Arrow :=
    ⟨inferInstance, inferInstance, _, isTopologicalBasis_isOpen_ordConnected, fun _ hU ↦ hU.2⟩
  exact ProdLex.not_separableSpace (show (0 : Fin 3) < 1 by decide)
    (show (1 : Fin 3) < 2 by decide) (h Arrow hgo ⟨witness, dense_witness, lindelof_witness⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp4722
