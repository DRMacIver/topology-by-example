/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Bounds

/-!
# Character tests at zero

A scalar test may additionally be required to vanish on a specified
finite set. Such constraints give closed sets of parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {n m N : ℕ} [NeZero N]

/-- A finite test at zero. -/
def Good (r : D → E) (b : Dual E) (y : Fin n → Dual D) :=
  ∀ x ∈ K y, b (r x) = 0

/-- Parameters admitting a test of length n whose kernel contains S. -/
def stage (r : D → E) (n : ℕ) (S : Set D) :=
  {b : Dual E | ∃ y : Fin n → Dual D, Good r b y ∧ S ⊆ K y}

variable {r : D → E}

theorem at_zero (h : Matches r) (hr : r 0 = 0) (b : Dual E) : ∃ n, b ∈ stage r n ∅ := by
  obtain ⟨n, y, hy⟩ := h b 0
  exact ⟨n, y, fun x hx ↦ by simpa [hr] using hy x hx, empty_subset _⟩

theorem stage_mono (h : n ≤ m) : stage r n ∅ ⊆ stage r m ∅ := by
  rintro b ⟨y, hy, -⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  refine ⟨Fin.append y (fun _ : Fin k ↦ 0), fun x hx ↦ hy x ?_, empty_subset _⟩
  exact mem_K.mpr fun i ↦ by simpa using mem_K.mp hx (Fin.castAdd k i)

theorem stage_add {a b : Dual E} (ha : a ∈ stage r n ∅) (hb : b ∈ stage r m ∅) :
    a + b ∈ stage r (n + m) ∅ := by
  obtain ⟨y, hy, -⟩ := ha
  obtain ⟨z, hz, -⟩ := hb
  refine ⟨Fin.append y z, fun x hx ↦ ?_, empty_subset _⟩
  have ha' := hy x (mem_K.mpr fun i ↦ by simpa using mem_K.mp hx (Fin.castAdd m i))
  have hb' := hz x (mem_K.mpr fun i ↦ by simpa using mem_K.mp hx (Fin.natAdd n i))
  rw [AddMonoidHom.add_apply, ha', hb', add_zero]

theorem closed_good (hD : ∀ x : D, N • x = 0) :
    IsClosed {p : Dual E × (Fin n → Dual D) | Good r p.1 p.2} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨b, y⟩ hn
  change ¬ Good r b y at hn
  unfold Good at hn
  push Not at hn
  obtain ⟨x, hx, hne⟩ := hn
  have h₁ : ∀ᶠ p : Dual E × (Fin n → Dual D) in 𝓝 (b, y), p.1 (r x) ≠ 0 :=
    (((eval_continuous (r x)).comp continuous_fst).tendsto (b, y)).eventually
      (eventually_ne_nhds hne)
  have h₂ : ∀ᶠ p : Dual E × (Fin n → Dual D) in 𝓝 (b, y), ∀ i, p.2 i x = 0 := by
    refine Filter.eventually_all.mpr fun i ↦ ?_
    exact (((continuous_apply i).comp continuous_snd).continuousAt.tendsto.eventually
      (eval_fixed hD x (y i))).mono fun _ he ↦ he.trans (mem_K.mp hx i)
  exact (h₁.and h₂).mono fun _ h hg ↦ h.1 (hg x (mem_K.mpr h.2))

theorem closed_stage (hD : ∀ x : D, N • x = 0) (r : D → E) (n : ℕ) (S : Set D) :
    IsClosed (stage r n S) := by
  let A := {p : Dual E × (Fin n → Dual D) | Good r p.1 p.2}
  let B := ⋂ x ∈ S, ⋂ i : Fin n, {p : Dual E × (Fin n → Dual D) | p.2 i x = 0}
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

end TopologyByExample.OpenProblems.Resolved.BohrLocal
