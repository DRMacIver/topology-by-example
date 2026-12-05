import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_5.I2_5_D_inverse_sequences_suffice
import Engelking.Ch2.S2_5.I2_5_11

open Set Topology

namespace Engelking

universe u

/-- In a directed set without a maximum, any two elements have a strictly larger common upper bound. -/
private lemma exists_gt_ge_pair {D : Type u} [Preorder D] [IsDirected D (· ≤ ·)] [NoMaxOrder D] (a x : D) :
    ∃ b : D, a < b ∧ x ≤ b := by
  obtain ⟨u, hau, hxu⟩ := exists_ge_ge a x
  obtain ⟨b, hub⟩ := exists_gt u
  exact ⟨b, lt_of_le_of_lt hau hub, hxu.trans hub.le⟩

/-- Engelking 2.5.D.countable-cofinal-linear. A countably infinite directed set `D` contains a cofinal subset
`C` which is linearly ordered by `≤` and order-isomorphic to the positive integers `ℕ+`.
Erratum (D3): the literal statement with "countable" read as "finite or countably infinite" is false, since a
finite directed set has no infinite subset. The intended claim, for countably infinite `D`, is formalized here
(`Infinite D`). -/
theorem exists_cofinal_isChain_orderIso_pnat (D : Type u) [Preorder D] [IsDirected D (· ≤ ·)]
    [Countable D] [Infinite D] [NoMaxOrder D] :
    ∃ C : Set D, IsChain (· ≤ ·) C ∧ (∀ d : D, ∃ c ∈ C, d ≤ c) ∧ Nonempty (C ≃o ℕ+) := by
  have : Nonempty D := Infinite.nonempty D
  obtain ⟨f, hf⟩ := exists_surjective_nat D
  -- Build a strictly increasing sequence `c` that dominates the enumeration `f`.
  have hnext : ∀ a x : D, ∃ b : D, a < b ∧ x ≤ b := fun a x => exists_gt_ge_pair a x
  choose next hnext1 hnext2 using hnext
  let c : ℕ → D := fun n => Nat.rec (motive := fun _ => D) (f 0) (fun k a => next a (f (k + 1))) n
  have hc_succ : ∀ k, c (k + 1) = next (c k) (f (k + 1)) := fun k => rfl
  have hstep : ∀ k, c k < c (k + 1) := fun k => by
    rw [hc_succ]
    exact hnext1 _ _
  have hmono : StrictMono c := strictMono_nat_of_lt_succ hstep
  have hfc : ∀ k, f k ≤ c k := by
    intro k
    cases k with
    | zero => exact le_rfl
    | succ k =>
      rw [hc_succ]
      exact hnext2 _ _
  -- Reindex the sequence by the positive integers.
  let g : ℕ+ → D := fun n => c (n : ℕ)
  have hg : StrictMono g := fun a b h => hmono (by exact_mod_cast h)
  have hcof : ∀ d : D, ∃ x ∈ Set.range g, d ≤ x := by
    intro d
    obtain ⟨k, rfl⟩ := hf d
    refine ⟨g ⟨k + 1, Nat.succ_pos k⟩, ⟨⟨k + 1, Nat.succ_pos k⟩, rfl⟩, ?_⟩
    exact (hfc k).trans (hmono.monotone (Nat.le_succ k))
  refine ⟨Set.range g, hg.monotone.isChain_range, hcof, ?_⟩
  let emb : ℕ+ ↪o Set.range g :=
    OrderEmbedding.ofStrictMono (fun n => (⟨g n, n, rfl⟩ : Set.range g)) (fun a b h => hg h)
  have hsurj : Function.Surjective emb := by
    rintro ⟨x, n, hn⟩
    exact ⟨n, Subtype.ext hn⟩
  exact ⟨(OrderIso.ofSurjective emb hsurj).symm⟩

end Engelking
