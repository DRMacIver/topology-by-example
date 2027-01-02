/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.PnRows.Blocks
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Avoiding new branches with finitely many alternatives

A family of finite blocks with at most `m` numbered positions comes with `m + 1` alternatives
at each of unboundedly many rows. In a fixed position, the different alternatives at a row are
incomparable but have the same predecessors below the row. Earlier rows lie entirely below later
row indices.

If there is a cofinal chain through one alternative, pass to rows where a single position is on
the chain. At this position, in every later alternative the nodes on these rows are pairwise
incomparable. Indeed, the later node would otherwise have two incomparable predecessors from
the earlier row. This eliminates the position from any future chain. Since we cannot eliminate
`m + 1` positions, we obtain an unbounded family of blocks with no cofinal chain in their union.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R I J d U : ZFSet.{u}} {m : ℕ}

/-- The index of the block at row `α` in alternative `l`. -/
def optionIndex (U α : ZFSet.{u}) (l : ℕ) : ZFSet.{u} :=
  apply (apply U α) (zfNat l)

/-- Facts about the alternatives at a single row that depend on the tree order. -/
def Aligned (R d t α b W : ZFSet.{u}) : Prop :=
  ∀ i ∈ b, ∀ j ∈ b, i ∈ j → ∀ x ∈ W, ∀ y ∈ W, ∀ a ∈ ZFSet.omega,
    Tr d (apply t i) x a → Tr d (apply t j) y a →
      ZFSet.pair x y ∉ R ∧ ∀ z ∈ α, ZFSet.pair z x ∈ R → ZFSet.pair z y ∈ R

/-- An unbounded family of aligned alternatives with separated rows. -/
structure Alternatives (N : Set ZFSet.{u}) [TransitiveModel N] (R I J d U : ZFSet.{u}) (m : ℕ) :
    Prop where
  blocks : IsBlocks N I d m
  tree : IsTreeOrder N R
  mem : J ∈ N
  sub : J ⊆ aleph1In N
  cofinal : IsCofinalAleph1In N J
  table : U ∈ N
  index : ∀ α ∈ J, ∀ l ≤ m, optionIndex U α l ∈ I
  above : ∀ α ∈ J, ∀ l ≤ m, α ∈ optionIndex U α l
  ord : ∀ α ∈ J, ∀ l ≤ m, ∀ n ≤ m, l < n → optionIndex U α l ∈ optionIndex U α n
  aligned : ∀ α ∈ J, Aligned R d (apply U α) α (zfNat (m + 1)) (aleph1In N)
  gap : ∀ α ∈ J, ∀ β ∈ J, α ∈ β → ∀ l ≤ m, optionIndex U α l ∈ β ∧
    ∀ x a, Tr d (optionIndex U α l) x a → x ∈ β

theorem IsBlocks.node (h : IsBlocks N I d m) {k x n} (hx : Tr d k x n) :
    x ∈ aleph1In N :=
  (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (h.num_sub hx)).2).1

private theorem Alternatives.later (h : Alternatives N R I J d U m)
    {α β l} (hα : α ∈ J) (hβ : β ∈ J) (hαβ : α ∈ β) (hl : l ≤ m) :
    optionIndex U α l ∈ optionIndex U β l :=
  ((isOrdinal_aleph1In (M := N)).mem (h.blocks.sub (h.index β hβ l hl))).isTransitive.mem_trans
    (h.gap α hα β hβ hαβ l hl).1 (h.above β hβ l hl)

private theorem Alternatives.eliminate (h : Alternatives N R I J d U m)
    {α β l n a x y x' y'} (hα : α ∈ J) (hβ : β ∈ J) (hαβ : α ∈ β)
    (hl : l ≤ m) (hn : n ≤ m) (hln : l < n)
    (hx : Tr d (optionIndex U α l) x (zfNat a))
    (hy : Tr d (optionIndex U β l) y (zfNat a))
    (hx' : Tr d (optionIndex U α n) x' (zfNat a))
    (hy' : Tr d (optionIndex U β n) y' (zfNat a))
    (hxy : ZFSet.pair x y ∈ R) : ZFSet.pair x' y' ∉ R := by
  have ha := h.aligned α hα _ (zfNat_mem_iff.mpr (Nat.lt_succ_of_le hl))
    _ (zfNat_mem_iff.mpr (Nat.lt_succ_of_le hn)) (zfNat_mem_iff.mpr hln)
    _ (h.blocks.node hx) _ (h.blocks.node hx') _ (zfNat_mem_omega a) hx hx'
  have hb := h.aligned β hβ _ (zfNat_mem_iff.mpr (Nat.lt_succ_of_le hl))
    _ (zfNat_mem_iff.mpr (Nat.lt_succ_of_le hn)) (zfNat_mem_iff.mpr hln)
    _ (h.blocks.node hy) _ (h.blocks.node hy') _ (zfNat_mem_omega a) hy hy'
  have hxx' := h.blocks.order _ (h.index α hα l hl) _ (h.index α hα n hn)
    (h.ord α hα l hl n hn hln) _ _ _ _ hx hx'
  exact fun hp ↦ ha.1 (h.tree.pred _ _ _ (hb.2 x
    ((h.gap α hα β hβ hαβ l hl).2 _ _ hx) hxy) hp hxx')

/-- Select an unbounded family from the rows containing no cofinal chain in the union
of its blocks. -/
theorem Alternatives.select (h : Alternatives N R I J d U m) :
    ∃ K ∈ N, K ⊆ I ∧ IsCofinalAleph1In N K ∧
      (∀ k ∈ K, ∃ α ∈ J, ∃ l ≤ m, k = optionIndex U α l) ∧
      ∀ C ∈ N, C ⊆ aleph1In N → (∀ x ∈ C, ∃ k ∈ K, ∃ a, Tr d k x a) →
        (∀ x ∈ C, ∀ y ∈ C, x ∈ y → ZFSet.pair x y ∈ R) → ¬ IsCofinalAleph1In N C := by
  by_contra hno
  have hU := h.table
  have hd := h.blocks.num_mem
  have ho := isOrdinal_aleph1In (M := N)
  have key (l : ℕ) (hl : l ≤ m + 1) :
      ∃ A ∈ N, A ⊆ J ∧ IsCofinalAleph1In N A ∧ ∃ F ⊆ Finset.range m, F.card = l ∧
        ∀ a ∈ F, ∀ n ≤ m, l ≤ n → ∀ α ∈ A, ∀ β ∈ A, α ∈ β →
          ∀ x y, Tr d (optionIndex U α n) x (zfNat a) →
            Tr d (optionIndex U β n) y (zfNat a) → ZFSet.pair x y ∉ R := by
    induction l with
    | zero =>
      exact ⟨J, h.mem, fun _ hx ↦ hx, h.cofinal, ∅, Finset.empty_subset _, rfl, by simp⟩
    | succ l ih =>
      have hl' := Nat.le_of_succ_le_succ hl
      obtain ⟨A, hA, hAJ, hAu, F, hF, hFl, hkill⟩ := ih (Nat.le_of_succ_le hl)
      let K := ZFSet.sep (fun k ↦ ∃ α ∈ A, k = optionIndex U α l) I
      have hlN := zfNat_mem (M := N) l
      have hK : K ∈ N := sep_mem_of_definable (by unfold optionIndex
                                                  zfdef [DefTerm.apply]) h.blocks.mem
      have hKu : IsCofinalAleph1In N K := by
        intro γ hγ
        obtain ⟨α, hα, hγα⟩ := hAu γ hγ
        have hi := h.index α (hAJ hα) l hl'
        exact ⟨_, ZFSet.mem_sep.mpr ⟨hi, α, hα, rfl⟩,
          (ho.mem (h.blocks.sub hi)).isTransitive.mem_trans hγα (h.above α (hAJ hα) l hl')⟩
      have hbad : ¬ ∀ C ∈ N, C ⊆ aleph1In N → (∀ x ∈ C, ∃ k ∈ K, ∃ a, Tr d k x a) →
          (∀ x ∈ C, ∀ y ∈ C, x ∈ y → ZFSet.pair x y ∈ R) → ¬ IsCofinalAleph1In N C := by
        refine fun hc ↦ hno ⟨K, hK, ZFSet.sep_subset, hKu, fun k hk ↦ ?_, hc⟩
        obtain ⟨-, α, hα, he⟩ := ZFSet.mem_sep.mp hk
        exact ⟨α, hAJ hα, l, hl', he⟩
      push Not at hbad
      obtain ⟨C, hC, hCs, hCK, hchain, hCu⟩ := hbad
      let D (a : ℕ) := ZFSet.sep (fun x ↦ ∃ α ∈ A, Tr d (optionIndex U α l) x (zfNat a)) C
      obtain ⟨a, ha, hDu⟩ := hCu.exists_of_finite hCs (Finset.range m) D fun x hx ↦ by
        obtain ⟨k, hk, j, hj⟩ := hCK x hx
        obtain ⟨hkI, α, hα, rfl⟩ := ZFSet.mem_sep.mp hk
        obtain ⟨a, ha, rfl⟩ := h.blocks.bound _ hkI _ _ hj
        exact ⟨a, Finset.mem_range.mpr ha, ZFSet.mem_sep.mpr ⟨hx, α, hα, hj⟩⟩
      let B := ZFSet.sep (fun α ↦ ∃ x ∈ C, Tr d (optionIndex U α l) x (zfNat a)) A
      have haN := zfNat_mem (M := N) a
      have hB : B ∈ N := sep_mem_of_definable (by unfold optionIndex Tr
                                                  zfdef [DefTerm.apply]) hA
      have hBA : B ⊆ A := ZFSet.sep_subset
      have hBJ : B ⊆ J := fun _ hx ↦ hAJ (hBA hx)
      have hBu : IsCofinalAleph1In N B := by
        intro γ hγ
        obtain ⟨β, hβ, hγβ⟩ := hAu γ hγ
        obtain ⟨x, hx, hβx⟩ := hDu β (h.sub (hAJ hβ))
        obtain ⟨hxC, α, hα, hx⟩ := ZFSet.mem_sep.mp hx
        refine ⟨α, ZFSet.mem_sep.mpr ⟨hα, x, hxC, hx⟩, ?_⟩
        have hαO := ho.mem (h.sub (hAJ hα))
        rcases hαO.mem_trichotomous (ho.mem (h.sub (hAJ hβ))) with h' | rfl | h'
        · exact (ZFSet.mem_asymm hβx ((h.gap _ (hAJ hα) _ (hAJ hβ) h' l hl').2 _ _ hx)).elim
        · exact hγβ
        · exact hαO.isTransitive.mem_trans hγβ h'
      have hpair (α) (hα : α ∈ B) (β) (hβ : β ∈ B) (hαβ : α ∈ β) :
          ∃ x y, Tr d (optionIndex U α l) x (zfNat a) ∧
            Tr d (optionIndex U β l) y (zfNat a) ∧ ZFSet.pair x y ∈ R := by
        obtain ⟨x, hx, h1⟩ := (ZFSet.mem_sep.mp hα).2
        obtain ⟨y, hy, h2⟩ := (ZFSet.mem_sep.mp hβ).2
        exact ⟨x, y, h1, h2, hchain x hx y hy (h.blocks.order _
          (h.index _ (hBJ hα) l hl') _ (h.index _ (hBJ hβ) l hl')
          (h.later (hBJ hα) (hBJ hβ) hαβ hl') _ _ _ _ h1 h2)⟩
      have haF : a ∉ F := by
        obtain ⟨α, hα, -⟩ := hBu _ omega_mem_aleph1In
        obtain ⟨β, hβ, hαβ⟩ := hBu α (h.sub (hBJ hα))
        obtain ⟨x, y, h1, h2, hxy⟩ := hpair _ hα _ hβ hαβ
        exact fun h' ↦ hkill a h' l hl' le_rfl _ (hBA hα) _ (hBA hβ) hαβ x y h1 h2 hxy
      refine ⟨B, hB, hBJ, hBu, insert a F, Finset.insert_subset_iff.mpr ⟨ha, hF⟩,
        (Finset.card_insert_of_notMem haF).trans (congrArg Nat.succ hFl),
        fun b hb n hn hln α hα β hβ hαβ x y hx hy ↦ ?_⟩
      rcases Finset.mem_insert.mp hb with rfl | hb
      · obtain ⟨x', y', h1, h2, hxy⟩ := hpair _ hα _ hβ hαβ
        exact h.eliminate (hBJ hα) (hBJ hβ) hαβ hl' hn hln h1 h2 hx hy hxy
      · exact hkill b hb n hn (Nat.le_of_succ_le hln) _ (hBA hα) _ (hBA hβ) hαβ x y hx hy
  obtain ⟨_, -, -, -, F, hF, hFm, -⟩ := key (m + 1) le_rfl
  exact Nat.not_succ_le_self m (hFm.symm.le.trans
    ((Finset.card_le_card hF).trans (Finset.card_range m).le))

end TopologyByExample.Forcing.PnRows
