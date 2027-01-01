/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestNodes.Alternatives
import TopologyByExample.Forcing.FarRelationRows.Components
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Separating and thinning the chosen rows

The choices at each row are indexed by a finite ordinal. First pass to a sparse set of rows so
that all earlier indices and block elements lie below the current row. After eliminating branches,
apply the thinning hypothesis to the unnumbered blocks and use their disjointness.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R I J d U : ZFSet.{u}} {m : ℕ}

theorem IsBlocks.extend (h : IsBlocks N I d m) {N' : Set ZFSet.{u}} [TransitiveModel N']
    (hs : N ⊆ N') (he : aleph1In N' = aleph1In N) : IsBlocks N' I d m where
  mem := hs h.mem
  sub := he.symm ▸ h.sub
  cofinal := fun γ hγ ↦ h.cofinal γ (he ▸ hγ)
  num_mem := hs h.num_mem
  num_sub := by rw [he]; exact h.num_sub
  finite := h.finite
  order := h.order
  bound := h.bound
  inj := h.inj

theorem IsBlocks.finite_nodes (h : IsBlocks N I d m) {k} (hk : k ∈ I) :
    {x | ∃ n, Tr d k x n}.Finite := by
  refine ((h.finite k hk).image FarRelationRows.fst).subset ?_
  rintro x ⟨n, hn⟩
  exact ⟨_, hn, FarRelationRows.fst_pair⟩

theorem IsBlocks.disjoint (h : IsBlocks N I d m) {k l x i j} (hk : k ∈ I) (hl : l ∈ I)
    (hne : k ≠ l) (hx : Tr d k x i) (hy : Tr d l x j) : False := by
  have ho := isOrdinal_aleph1In (M := N)
  rcases (ho.mem (h.sub hk)).mem_trichotomous (ho.mem (h.sub hl)) with h' | h' | h'
  · exact ZFSet.mem_irrefl _ (h.order _ hk _ hl h' _ _ _ _ hx hy)
  · exact hne h'
  · exact ZFSet.mem_irrefl _ (h.order _ hl _ hk h' _ _ _ _ hy hx)

/-- The entries of a row form a strictly increasing tuple of indices above `α`. -/
def Row (I t α b : ZFSet.{u}) : Prop :=
  ∀ i ∈ b, apply t i ∈ I ∧ α ∈ apply t i ∧ ∀ j ∈ b, i ∈ j → apply t i ∈ apply t j

/-- Separate the rows to place all their nodes below the next row. -/
theorem IsBlocks.separate (h : IsBlocks N I d m) (hR : IsTreeOrder N R)
    (hU : U ∈ N) (hJ : J ∈ N) (hJs : J ⊆ aleph1In N) (hJu : IsCofinalAleph1In N J)
    (hrow : ∀ α ∈ J, Row I (apply U α) α (zfNat (m + 1)))
    (ha : ∀ α ∈ J, Aligned R d (apply U α) α (zfNat (m + 1)) (aleph1In N)) :
    ∃ L ⊆ J, Alternatives N R I L d U m := by
  have hO := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  have hlim := (isLimitOrdinal_aleph1In (M := N)).2.2
  have hw := omega_mem (M := N)
  have hd := h.num_mem
  have hb := zfNat_mem (M := N) (m + 1)
  let Bad (α β : ZFSet.{u}) := ∃ i ∈ zfNat (m + 1), apply (apply U α) i ∉ β ∨
    ∃ x ∈ aleph1In N, ∃ a ∈ ZFSet.omega, Tr d (apply (apply U α) i) x a ∧ x ∉ β
  have hbad : Definable2 N Bad := by unfold Bad Tr; zfdef [DefTerm.apply]
  obtain ⟨L, hL, hLJ, hLu, hs⟩ := exists_sparse hJ hJs hJu hbad fun α hα ↦ by
    let D (i : ZFSet.{u}) := insert (apply (apply U α) i) {x | ∃ n, Tr d (apply (apply U α) i) x n}
    have hD (i) (hi : i ∈ zfNat (m + 1)) : (D i).Finite :=
      (h.finite_nodes (hrow _ hα _ hi).1).insert _
    have hF := (finite_zfNat (m + 1)).biUnion fun i hi ↦ hD i hi
    have h0 : ∅ ∈ aleph1In N := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
    obtain ⟨β, hβ, hb⟩ := exists_bound_finite ho h0
      (fun γ hγ ↦ ⟨_, hlim γ hγ, ZFSet.mem_insert _ _⟩) hF fun x hx ↦ by
        obtain ⟨i, hi, hx⟩ := Set.mem_iUnion₂.mp hx
        rcases hx with rfl | ⟨n, hn⟩
        · exact h.sub (hrow _ hα i hi).1
        · exact h.node hn
    refine ⟨β, hβ, fun γ hγ ⟨i, hi, h'⟩ ↦ ?_⟩
    by_contra hn
    have hsub := ((ho.mem (hJs hγ)).mem_or_subset (ho.mem hβ)).resolve_left hn
    rcases h' with h' | ⟨x, _, a, _, hx, h'⟩
    · exact h' (hsub (hb _ (Set.mem_biUnion hi (Set.mem_insert _ _))))
    · exact h' (hsub (hb _ (Set.mem_biUnion hi (.inr ⟨a, hx⟩))))
  have hnum {l : ℕ} (hl : l ≤ m) : zfNat.{u} l ∈ zfNat (m + 1) :=
    zfNat_mem_iff.mpr (Nat.lt_succ_of_le hl)
  refine ⟨L, hLJ, h, hR, hL, fun _ hx ↦ hJs (hLJ hx), hLu, hU,
    fun α hα _ hl ↦ (hrow α (hLJ hα) _ (hnum hl)).1,
    fun α hα _ hl ↦ (hrow α (hLJ hα) _ (hnum hl)).2.1,
    fun α hα _ hl _ hn hln ↦
      (hrow α (hLJ hα) _ (hnum hl)).2.2 _ (hnum hn) (zfNat_mem_iff.mpr hln),
    fun α hα ↦ ha α (hLJ hα), fun α hα β hβ hαβ l hl ↦ ?_⟩
  have h' := hs α hα β hβ hαβ
  refine ⟨by_contra fun hn ↦ h' ⟨_, hnum hl, .inl hn⟩, fun x a hx ↦ by_contra fun hn ↦ ?_⟩
  exact h' ⟨_, hnum hl, .inr ⟨x, h.node hx, a,
    (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (h.num_sub hx)).2).2, hx, hn⟩⟩

/-- In a further model of the thinning class, get unboundedly many pairwise incomparable blocks
from our alternatives. Only pairs from different blocks are required to be incomparable. -/
theorem Alternatives.thin {M N : CTM.{u}} {Nice : CTM.{u} → Prop}
    (h : Alternatives N.carrier R I J d U m) (ht : IsThinning M Nice) (hN : Nice N)
    (hR : R ∈ N.carrier) :
    ∃ N', Nice N' ∧ ∃ L ∈ N'.carrier, L ⊆ I ∧ IsCofinalAleph1In N'.carrier L ∧
      (∀ k ∈ L, ∃ α ∈ J, ∃ l ≤ m, k = optionIndex U α l) ∧
      ∀ k ∈ L, ∀ l ∈ L, k ≠ l → ∀ x y i j, Tr d k x i → Tr d l y j → ZFSet.pair x y ∉ R := by
  obtain ⟨K, hK, hKI, hKu, hchoose, hchain⟩ := h.select
  have hO := aleph1In_mem (M := N.carrier)
  have hd := h.blocks.num_mem
  have hw := omega_mem (M := N.carrier)
  let ρ := ZFSet.pairSep (fun k x ↦ ∃ n ∈ ZFSet.omega, Tr d k x n) I (aleph1In N.carrier)
  have hρ : ρ ∈ N.carrier := pairSep_mem (by unfold Tr; zfdef) h.blocks.mem hO
  have hρs : ρ ⊆ ZFSet.prod (aleph1In N.carrier) (aleph1In N.carrier) := by
    intro z hz
    obtain ⟨k, hk, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨h.blocks.sub hk, hx⟩
  have hρm {k x} (hk : k ∈ K) : ZFSet.pair k x ∈ ρ ↔ ∃ n, Tr d k x n := by
    unfold ρ
    rw [pair_mem_pairSep]
    refine ⟨fun h ↦ let ⟨n, _, hn⟩ := h.2.2; ⟨n, hn⟩, ?_⟩
    rintro ⟨n, hn⟩
    exact ⟨hKI hk, h.blocks.node hn, n,
      (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (h.blocks.num_sub hn)).2).2, hn⟩
  obtain ⟨N', hN', -, L, hL, hLK, hLu, hap⟩ :=
    ht.thin N hN R hR h.tree ρ hρ hρs K hK (fun _ hx ↦ h.blocks.sub (hKI hx)) hKu
      (fun _ hk ↦ (h.blocks.finite_nodes (hKI hk)).subset fun _ hx ↦ (hρm hk).mp hx)
      fun C hC hCs hCK ↦ hchain C hC hCs fun x hx ↦ by
        obtain ⟨k, hk, h⟩ := hCK x hx
        exact ⟨k, hk, (hρm hk).mp h⟩
  refine ⟨N', hN', L, hL, fun _ hx ↦ hKI (hLK hx), hLu,
    fun k hk ↦ hchoose k (hLK hk), fun k hk l hl hne x y i j hx hy ↦ ?_⟩
  have hk' := hLK hk
  have hl' := hLK hl
  refine hap _ hk _ hl _ _ ((hρm hk').mpr ⟨i, hx⟩) ((hρm hl').mpr ⟨j, hy⟩) ?_ ?_
  · intro hm
    obtain ⟨n, hn⟩ := (hρm hl').mp hm
    exact h.blocks.disjoint (hKI hk') (hKI hl') hne hx hn
  · intro hm
    obtain ⟨n, hn⟩ := (hρm hk').mp hm
    exact h.blocks.disjoint (hKI hk') (hKI hl') hne hn hy

end TopologyByExample.Forcing.PnRows
