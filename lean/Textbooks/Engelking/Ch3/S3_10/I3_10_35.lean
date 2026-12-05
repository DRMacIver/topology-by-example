import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_34
open Set Topology Filter
namespace Engelking

universe u

/-- Diagonal subsequence machinery: `subSeq ψ k` is the composite of the first `k` extraction maps
`ψ 0 _, ψ 1 _, …`, each applied to the subsequence produced so far. -/
private def subSeq (ψ : ℕ → (ℕ → ℕ) → ℕ → ℕ) : ℕ → ℕ → ℕ
  | 0 => id
  | k + 1 => subSeq ψ k ∘ ψ k (subSeq ψ k)

/-- A strictly increasing self-map of `ℕ` dominates the identity. -/
private lemma le_of_strictMono_nat {f : ℕ → ℕ} (hf : StrictMono f) (n : ℕ) : n ≤ f n := by
  induction n with
  | zero => exact Nat.zero_le _
  | succ n ih => exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (hf (Nat.lt_succ_self n)))

private lemma subSeq_strictMono {ψ : ℕ → (ℕ → ℕ) → ℕ → ℕ} (hψ : ∀ k φ, StrictMono (ψ k φ)) :
    ∀ k, StrictMono (subSeq ψ k)
  | 0 => strictMono_id
  | k + 1 => (subSeq_strictMono hψ k).comp (hψ k _)

/-- The diagonal `n ↦ subSeq ψ n n` is strictly increasing. -/
private lemma subSeq_diag_strictMono {ψ : ℕ → (ℕ → ℕ) → ℕ → ℕ} (hψ : ∀ k φ, StrictMono (ψ k φ)) :
    StrictMono (fun n => subSeq ψ n n) := by
  refine strictMono_nat_of_lt_succ fun n => ?_
  have h1 : subSeq ψ n n < subSeq ψ n (n + 1) := subSeq_strictMono hψ n (Nat.lt_succ_self n)
  have h2 : subSeq ψ n (n + 1) ≤ subSeq ψ n (ψ n (subSeq ψ n) (n + 1)) :=
    (subSeq_strictMono hψ n).monotone (le_of_strictMono_nat (hψ n (subSeq ψ n)) (n + 1))
  exact lt_of_lt_of_le h1 h2

/-- Every later stage is a reindexing of an earlier one. -/
private lemma subSeq_add {ψ : ℕ → (ℕ → ℕ) → ℕ → ℕ} (hψ : ∀ k φ, StrictMono (ψ k φ)) (k : ℕ) :
    ∀ j, ∃ ρ : ℕ → ℕ, StrictMono ρ ∧ subSeq ψ (k + j) = subSeq ψ k ∘ ρ
  | 0 => ⟨id, strictMono_id, rfl⟩
  | j + 1 => by
      obtain ⟨ρ, hρ, heq⟩ := subSeq_add hψ k j
      refine ⟨ρ ∘ ψ (k + j) (subSeq ψ (k + j)), hρ.comp (hψ _ _), ?_⟩
      have hsucc : subSeq ψ (k + (j + 1)) = subSeq ψ (k + j) ∘ ψ (k + j) (subSeq ψ (k + j)) := rfl
      rw [hsucc, heq]
      rfl

/-- Engelking 3.10.35. A countable product of sequentially compact spaces is sequentially compact. The
product carries the Cartesian (product) topology, which is Mathlib's `Pi` topology on `∀ i, X i`. -/
theorem isSequentiallyCompactSpace_pi_countable {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (h : ∀ i, IsSequentiallyCompactSpace (X i)) :
    IsSequentiallyCompactSpace (∀ i, X i) := by
  classical
  rw [isSequentiallyCompactSpace_iff]
  have : ∀ i, T2Space (X i) := fun i => (h i).1
  refine ⟨inferInstance, ⟨fun z _ => ?_⟩⟩
  -- Each coordinate has a convergent subsequence along any given subsequence.
  have hstep : ∀ (k : ℕ) (φ : ℕ → ℕ), ∃ ψ : ℕ → ℕ, StrictMono ψ ∧
      ∃ a : X k, Tendsto (fun n => z (φ (ψ n)) k) atTop (𝓝 a) := by
    intro k φ
    have := (h k).2
    obtain ⟨a, ψ, hψ, ha⟩ := SeqCompactSpace.tendsto_subseq (fun n => z (φ n) k)
    exact ⟨ψ, hψ, a, ha⟩
  choose ψ hψmono a ha using hstep
  refine ⟨fun i => a i (subSeq ψ i), mem_univ _, fun n => subSeq ψ n n,
    subSeq_diag_strictMono hψmono, ?_⟩
  rw [tendsto_pi_nhds]
  intro k
  have hg : Tendsto (fun m => z (subSeq ψ (k + 1) m) k) atTop (𝓝 (a k (subSeq ψ k))) :=
    ha k (subSeq ψ k)
  -- Diagonal terms from stage `k+1` on are terms of the stage-`(k+1)` subsequence, shifted forward.
  have key : ∀ n, k + 1 ≤ n → ∃ m, n ≤ m ∧ subSeq ψ n n = subSeq ψ (k + 1) m := by
    intro n hn
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hn
    obtain ⟨ρ, hρ, heq⟩ := subSeq_add hψmono (k + 1) j
    refine ⟨ρ (k + 1 + j), le_of_strictMono_nat hρ _, ?_⟩
    rw [heq, Function.comp_apply]
  rw [tendsto_nhds]
  intro s hs hmem
  obtain ⟨M, hM⟩ := eventually_atTop.1 (tendsto_nhds.1 hg s hs hmem)
  refine eventually_atTop.2 ⟨M + (k + 1), fun n hn => ?_⟩
  obtain ⟨m, hnm, hd⟩ := key n (by omega)
  show z (subSeq ψ n n) k ∈ s
  rw [hd]
  exact hM m (by omega)

end Engelking
