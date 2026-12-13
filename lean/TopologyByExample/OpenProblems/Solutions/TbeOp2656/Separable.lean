/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Patterns

/-!
# Separable powers indexed by at most continuum many coordinates

In the Hewitt–Marczewski–Pondiczery argument, distinct binary codes distinguish
all coordinates. On a finite family of coordinates finitely many bits suffice, so
the countably many tuples obtained from finite sets of bits are dense.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open TopologicalSpace

/-- A function of finitely many bits with values in the natural numbers. -/
abbrev Simple := Σ s : Finset ℕ, (s → Bool) → ℕ

variable {I N : Type}

/-- Apply a function of finitely many bits to the binary code of an index. -/
def sample (e : I ↪ (ℕ → Bool)) (q : Simple) (i : I) : ℕ :=
  q.2 fun n ↦ e i n.val

theorem sample_finite (e : I ↪ (ℕ → Bool)) (z : I → ℕ) (u : Finset I) :
    ∃ q, ∀ i ∈ u, sample e q i = z i := by
  classical
  have hd (i j : I) : ∃ n, e i n = e j n → i = j := by
    by_cases h : i = j
    · exact ⟨0, fun _ ↦ h⟩
    obtain ⟨n, hn⟩ := Function.ne_iff.mp (e.injective.ne h)
    exact ⟨n, fun he ↦ (hn he).elim⟩
  choose d hd using hd
  let s := u.biUnion fun i ↦ u.image (d i)
  let k : u → s → Bool := fun i n ↦ e i.val n.val
  have hk : Function.Injective k := by
    intro i j he
    have hm : d i j ∈ s := Finset.mem_biUnion.mpr
      ⟨i, i.property, Finset.mem_image.mpr ⟨j, j.property, rfl⟩⟩
    exact Subtype.ext (hd i j (congrFun he ⟨d i j, hm⟩))
  refine ⟨⟨s, Function.extend k (fun i ↦ z i.val) (fun _ ↦ 0)⟩, ?_⟩
  exact fun i hi ↦ hk.extend_apply (fun i ↦ z i.val) (fun _ ↦ 0) ⟨i, hi⟩

theorem separable_power [TopologicalSpace N] [SeparableSpace N] [Nonempty N]
    (hI : #I ≤ 𝔠) : SeparableSpace (I → N) := by
  classical
  have hcard : #I ≤ #(ℕ → Bool) := by
    simpa only [mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0] using hI
  obtain ⟨e⟩ := (le_def _ _).mp hcard
  let d := Pi.map fun _ : I ↦ denseSeq N
  let D := range (d ∘ sample e)
  have hd : DenseRange d := DenseRange.piMap fun _ ↦ denseRange_denseSeq N
  refine ⟨D, countable_range _, ?_⟩
  have hs : range d ⊆ closure D := by
    rintro _ ⟨z, rfl⟩
    choose q hq using sample_finite e z
    let t : Finset I → I → N := fun u ↦ d (sample e (q u))
    have ht : Tendsto t atTop (𝓝 (d z)) := by
      apply tendsto_pi_nhds.mpr
      intro i
      apply EventuallyEq.tendsto
      filter_upwards [eventually_ge_atTop ({i} : Finset I)] with u hu
      exact congrArg (denseSeq N) (hq u i (Finset.singleton_subset_iff.mp hu))
    exact mem_closure_of_tendsto ht (Eventually.of_forall fun u ↦ ⟨q u, rfl⟩)
  exact fun x ↦ closure_minimal hs isClosed_closure (hd x)

end TopologyByExample.OpenProblems.Solutions.TbeOp2656
