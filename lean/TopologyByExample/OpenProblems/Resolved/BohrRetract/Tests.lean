/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRetract.Bundle

/-!
# Finite character tests for a retraction

Continuity gives a finite character test at each point of the subgroup.
For a fixed number of tests, the dual parameters admitting such a test
at zero form a closed set, even with extra requirements on the kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRetract

variable {D : Type} [AddCommGroup D] {H : AddSubgroup D} {n m : ℕ}

/-- The local consequence of continuity at points of the retract. -/
def Tests (r : D → H) : Prop :=
  ∀ (b : Dual H) (v : H), ∃ n, ∃ y : Fin n → Dual D, ∀ x ∈ K y, b (r (v.val + x)) = b v

/-- A finite test at zero. -/
def Good (r : D → H) (b : Dual H) (y : Fin n → Dual D) :=
  ∀ x ∈ K y, b (r x) = 0

/-- Parameters admitting a test of length n whose kernel contains S. -/
def stage (r : D → H) (n : ℕ) (S : Set D) :=
  {b : Dual H | ∃ y : Fin n → Dual D, Good r b y ∧ S ⊆ K y}

variable {r : D → H}

theorem Tests.zero (h : Tests r) (b : Dual H) : ∃ n, b ∈ stage r n ∅ := by
  obtain ⟨n, y, hy⟩ := h b 0
  exact ⟨n, y, fun x hx ↦ by simpa using hy x hx, empty_subset _⟩

theorem stage_mono (h : n ≤ m) : stage r n ∅ ⊆ stage r m ∅ := by
  rintro b ⟨y, hy, -⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  refine ⟨Fin.append y (fun _ : Fin k ↦ 0), fun x hx ↦ hy x ?_, empty_subset _⟩
  exact mem_K.mpr fun i ↦ by simpa using mem_K.mp hx (Fin.castAdd k i)

theorem stage_add {a b : Dual H} (ha : a ∈ stage r n ∅) (hb : b ∈ stage r m ∅) :
    a + b ∈ stage r (n + m) ∅ := by
  obtain ⟨y, hy, -⟩ := ha
  obtain ⟨z, hz, -⟩ := hb
  refine ⟨Fin.append y z, fun x hx ↦ ?_, empty_subset _⟩
  have ha' := hy x (mem_K.mpr fun i ↦ by simpa using mem_K.mp hx (Fin.castAdd m i))
  have hb' := hz x (mem_K.mpr fun i ↦ by simpa using mem_K.mp hx (Fin.natAdd n i))
  rw [AddMonoidHom.add_apply, ha', hb', add_zero]

theorem closed_good (hD : ∀ x : D, 4 • x = 0) :
    IsClosed {p : Dual H × (Fin n → Dual D) | Good r p.1 p.2} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨b, y⟩ hn
  change ¬ Good r b y at hn
  unfold Good at hn
  push Not at hn
  obtain ⟨x, hx, hne⟩ := hn
  have h₁ : ∀ᶠ p : Dual H × (Fin n → Dual D) in 𝓝 (b, y), p.1 (r x) ≠ 0 :=
    (((eval_continuous (r x)).comp continuous_fst).tendsto (b, y)).eventually
      (eventually_ne_nhds hne)
  have h₂ : ∀ᶠ p : Dual H × (Fin n → Dual D) in 𝓝 (b, y), ∀ i, p.2 i x = 0 := by
    refine Filter.eventually_all.mpr fun i ↦ ?_
    exact (((continuous_apply i).comp continuous_snd).continuousAt.tendsto.eventually
      (eval_fixed hD x (y i))).mono fun _ he ↦ he.trans (mem_K.mp hx i)
  exact (h₁.and h₂).mono fun _ h hg ↦ h.1 (hg x (mem_K.mpr h.2))

theorem closed_stage (hD : ∀ x : D, 4 • x = 0) (r : D → H) (n : ℕ) (S : Set D) :
    IsClosed (stage r n S) := by
  let A := {p : Dual H × (Fin n → Dual D) | Good r p.1 p.2}
  let B := ⋂ x ∈ S, ⋂ i : Fin n, {p : Dual H × (Fin n → Dual D) | p.2 i x = 0}
  have hb : IsClosed B := isClosed_iInter fun x ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun i ↦ isClosed_eq
      ((eval_continuous x).comp ((continuous_apply i).comp continuous_snd)) continuous_const
  have he : stage r n S = Prod.fst '' (A ∩ B) := by
    ext b
    constructor
    · rintro ⟨y, hy, hs⟩
      exact ⟨(b, y), ⟨hy, mem_iInter₂.mpr fun x hx ↦ mem_iInter.mpr (mem_K.mp (hs hx))⟩, rfl⟩
    rintro ⟨⟨_, y⟩, ⟨hy, hs⟩, rfl⟩
    exact ⟨y, hy, fun x hx ↦ mem_K.mpr (mem_iInter.mp (mem_iInter₂.mp hs x hx))⟩
  rw [he]
  exact (((closed_good hD).inter hb).isCompact.image continuous_fst).isClosed

end TopologyByExample.OpenProblems.Resolved.BohrRetract
