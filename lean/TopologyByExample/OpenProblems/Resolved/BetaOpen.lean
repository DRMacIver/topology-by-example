/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.BetaTests
import TopologyByExample.OpenProblems.Resolved.BetaPi
import Mathlib.Topology.Baire.Lemmas

/-!
# TBE-OP-3197. Binary functions on βℕ are not projectively Baire

The row tests give a continuous open map onto the finite-support
binary sequences. This image is countable and has no isolated points.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CpBoolean

private theorem support {I : Type} {R : (I → Bool) → Prop} {U : Set {x // R x}}
    (ho : IsOpen U) (x : {x // R x}) (hx : x ∈ U) :
    ∃ F : Set I, F.Finite ∧ ∀ y : {x // R x}, EqOn y.val x.val F → y ∈ U := by
  have hi : IsInducing (Subtype.val : {x // R x} → I → Bool) := ⟨rfl⟩
  obtain ⟨V, hv, rfl⟩ := hi.isOpen_iff.mp ho
  obtain ⟨F, W, hw, hF⟩ := isOpen_pi_iff.mp hv x.val hx
  refine ⟨F, F.finite_toSet, fun y hy ↦ hF fun i h ↦ ?_⟩
  rw [hy h]
  exact (hw i h).2

private theorem unchanged {I : Type} {R : (I → Bool) → Prop} (x : {x // R x})
    {F : Set I} (hf : F.Finite) : ∀ᶠ y in 𝓝 x, EqOn y.val x.val F := by
  change ∀ᶠ y in 𝓝 x, ∀ ⦃i⦄, i ∈ F → y.val i = x.val i
  refine (eventually_all_finite hf).mpr fun i _ ↦ ?_
  have he : Continuous (fun y : {x // R x} ↦ y.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  exact he.continuousAt.eventually ((isOpen_discrete {x.val i}).mem_nhds rfl)

private theorem not_baire : ¬ BaireSpace Y := by
  intro h
  let U (n : ℕ) := ⋃ m ∈ Ici n, {y : Y | y.val m = true}
  have ho (n : ℕ) : IsOpen (U n) := by
    refine isOpen_biUnion fun m _ ↦ ?_
    have hm : Continuous (fun y : Y ↦ y.val m) :=
      (continuous_apply m).comp continuous_subtypeVal
    exact (isOpen_discrete ({true} : Set Bool)).preimage hm
  have hd (n : ℕ) : Dense (U n) := by
    intro y
    rw [mem_closure_iff]
    intro V hv hy
    obtain ⟨F, hf, he⟩ := support hv y hy
    obtain ⟨M, hm⟩ := hf.bddAbove
    let m := max n M + 1
    have hn : n ≤ m := by unfold m; omega
    have hM : M < m := by unfold m; omega
    let z := update y.val m true
    have hz : {i | z i = true}.Finite := by
      refine (y.property.insert m).subset fun i hi ↦ ?_
      by_cases h : i = m
      · exact Or.inl h
      · exact Or.inr ((update_of_ne h _ _).symm.trans hi)
    refine ⟨⟨z, hz⟩, he _ (fun i hi ↦ update_of_ne ((hm hi).trans_lt hM).ne _ _),
      mem_iUnion₂.mpr ⟨m, hn, ?_⟩⟩
    exact update_self _ _ _
  have : Nonempty Y := ⟨⟨fun _ ↦ false, by simp⟩⟩
  obtain ⟨y, hy⟩ := (dense_iInter_of_isOpen_nat ho hd).nonempty
  obtain ⟨M, hm⟩ := y.property.bddAbove
  obtain ⟨n, hn, he⟩ := mem_iUnion₂.mp (mem_iInter.mp hy (M+1))
  exact (Nat.not_succ_le_self M) (le_trans hn (hm he))

private theorem cont (d : Tests) : Continuous d.bits := by
  refine Continuous.subtype_mk (continuous_pi fun n ↦ ?_) _
  rw [continuous_iff_continuousAt]
  intro f
  exact tendsto_const_nhds.congr' ((unchanged f (d.probes_finite n)).mono
    fun _ h ↦ (d.agree h).symm)

private theorem isOpen (d : Tests) : IsOpenMap d.bits := by
  intro U ho
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨f, hf, rfl⟩
  obtain ⟨F, hF, he⟩ := support ho f hf
  obtain ⟨N, hN⟩ := d.cutoff hF
  filter_upwards [unchanged (d.bits f) (finite_Iio N)] with y hy
  obtain ⟨g, hg, ht⟩ := d.lift hF f hN y (fun _ h ↦ hy h)
  exact ⟨g, he g hg, ht⟩

private theorem surj (d : Tests) : Surjective d.bits := by
  intro y
  let f : D := ⟨fun _ ↦ false, continuous_const⟩
  obtain ⟨g, -, h⟩ := d.lift finite_empty f (N := 0) (by simp) y (by simp)
  exact ⟨g, h⟩

/-- TBE-OP-3197. The finite-support binary sequences occur as an open
continuous image of the space of binary functions on βℕ. -/
public theorem op3197 : ¬ TkachukCpOpenProblems.CpBetaNatBoolProjectivelyBaire := by
  intro h
  obtain ⟨V, hv, hp, hc⟩ := pi_family
  obtain ⟨d⟩ := tests V hv hp hc
  have hi : IsInducing (Subtype.val : Y → ℕ → Bool) := ⟨rfl⟩
  have : SecondCountableTopology Y := hi.secondCountableTopology
  exact not_baire (h Y d.bits inferInstance inferInstance (cont d) (isOpen d) (surj d))

end TopologyByExample.OpenProblems.Resolved.CpBoolean
