/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Sacks.Poset

/-!
# Finite binary sequences and the points they approximate

Elementary facts on initial segments of points of Cantor space, on unions of increasing
sequences of finite binary sequences, and on splitting nodes of trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

variable {t s v w x y T : ZFSet.{u}}

/-- A point of Cantor space, as a set-theoretic function. -/
abbrev IsPoint (x : ZFSet.{u}) : Prop := ZFSet.IsFunc ZFSet.omega.{u} (zfNat 2) x

/-- Finite binary sequences are finite sequences of natural numbers. -/
theorem node_fin (ht : t ∈ rndBinSeqs.{u}) : t ∈ finSeqs ZFSet.omega.{u} :=
  rndBinSeqs_subset_finSeqs ht

/-- A finite binary sequence is a function on a natural number. -/
theorem node_isFunc (ht : t ∈ rndBinSeqs.{u}) :
    ∃ n : ℕ, dom t = zfNat n ∧ ZFSet.IsFunc (zfNat n) (zfNat 2) t := by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp ht
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨n, dom_eq_of_isFunc hf, hf⟩

/-- A function from a natural number to `2` is a finite binary sequence. -/
theorem node_of_isFunc {n : ℕ} (h : ZFSet.IsFunc (zfNat n) (zfNat 2) t) : t ∈ rndBinSeqs.{u} :=
  mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, h⟩

/-- Of two finite parts of a function, the shorter one is contained in the longer one. -/
theorem node_subset {f : ZFSet.{u}} (hf : IsFunction f) (ht : t ∈ rndBinSeqs.{u})
    (h : t ⊆ f) (h' : s ⊆ f) (hd : dom t ⊆ dom s) : t ⊆ s := by
  intro p hp
  obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (node_fin ht)).1 p hp
  obtain ⟨c, hc⟩ := mem_dom.mp (hd (mem_dom.mpr ⟨b, hp⟩))
  exact hf.2 a c b (h' hc) (h hp) ▸ hc

/-- Two initial segments of a function are comparable. -/
theorem node_comparable {f : ZFSet.{u}} (hf : IsFunction f) (ht : t ∈ rndBinSeqs.{u})
    (hs : s ∈ rndBinSeqs.{u}) (h : t ⊆ f) (h' : s ⊆ f) : t ⊆ s ∨ s ⊆ t := by
  obtain ⟨m, hm, -⟩ := node_isFunc ht
  obtain ⟨n, hn, -⟩ := node_isFunc hs
  rcases le_total m n with hle | hle
  · exact .inl (node_subset hf ht h h' (hm ▸ hn ▸ zfNat_subset_iff.mpr hle))
  · exact .inr (node_subset hf hs h' h (hm ▸ hn ▸ zfNat_subset_iff.mpr hle))

/-- A node comparable with a longer one is an initial segment of it. -/
theorem subset_of_comparable (ht : t ∈ rndBinSeqs.{u}) (hs : s ∈ rndBinSeqs.{u})
    (h : t ⊆ s ∨ s ⊆ t) (hd : dom t ⊆ dom s) : t ⊆ s := by
  rcases h with h | h
  · exact h
  exact (finSeqs_eq_of_subset_dom (node_fin hs) (node_fin ht) h hd) ▸ fun _ h ↦ h

/-- A point has an initial segment of each finite length. -/
theorem exists_node (hx : IsPoint x) (n : ℕ) : ∃ t ∈ rndBinSeqs.{u}, t ⊆ x ∧ dom t = zfNat n := by
  have hs : (zfNat.{u} n) ⊆ dom x := (dom_eq_of_isFunc hx).symm ▸ fun _ h ↦
    isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) h
  have hd : dom (restrict x (zfNat n)) = zfNat n := dom_restrict_of_subset hs
  refine ⟨_, node_of_isFunc (n := n) ⟨fun p hp ↦ ?_, fun a ha ↦ ?_⟩, fun p hp ↦
    (mem_restrict.mp hp).1, hd⟩
  · obtain ⟨hpx, a, ha, b, rfl⟩ := mem_restrict.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hx.1 hpx)).2⟩
  · obtain ⟨b, hb⟩ := mem_dom.mp (hs ha)
    exact ⟨b, pair_mem_restrict.mpr ⟨hb, ha⟩, fun c hc ↦
      (isFunction_of_isFunc hx).2 a _ _ (pair_mem_restrict.mp hc).1 hb⟩

/-- A point has an initial segment longer than a given node and a given number. -/
theorem exists_node_above (hx : IsPoint x) (hs : s ∈ rndBinSeqs.{u}) (n : ℕ) :
    ∃ t ∈ rndBinSeqs.{u}, t ⊆ x ∧ zfNat n ⊆ dom t ∧ dom s ⊆ dom t := by
  obtain ⟨m, hm, -⟩ := node_isFunc hs
  obtain ⟨t, ht, htx, hd⟩ := exists_node hx (max m n)
  exact ⟨t, ht, htx, hd ▸ zfNat_subset_iff.mpr (le_max_right _ _),
    hd ▸ hm ▸ zfNat_subset_iff.mpr (le_max_left _ _)⟩

/-- Points with the same initial segments are equal. -/
theorem point_subset (hx : IsPoint x) (h : ∀ t ∈ rndBinSeqs.{u}, t ⊆ x → t ⊆ y) : x ⊆ y := by
  intro p hp
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hx.1 hp)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp ha
  obtain ⟨t, ht, htx, hd⟩ := exists_node hx (n + 1)
  obtain ⟨c, hc⟩ := mem_dom.mp (hd.symm ▸ zfNat_mem_iff.mpr n.lt_succ_self)
  exact h t ht htx ((isFunction_of_isFunc hx).2 _ _ _ (htx hc) hp ▸ hc)

/-- Two points are equal if all initial segments of the first belong to the second. -/
theorem point_eq (hx : IsPoint x) (hy : IsPoint y)
    (h : ∀ t ∈ rndBinSeqs.{u}, t ⊆ x → t ⊆ y) : x = y := by
  have hs := point_subset hx h
  refine ZFSet.ext fun p ↦ ⟨fun hp ↦ hs hp, fun hp ↦ ?_⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hy.1 hp)
  obtain ⟨c, hc⟩ := mem_dom.mp ((dom_eq_of_isFunc hx).symm ▸ ha)
  exact (isFunction_of_isFunc hy).2 _ _ _ (hs hc) hp ▸ hc

/-- The union of an increasing sequence of nodes of unbounded length is a point. -/
theorem point_of_chain {t : ℕ → ZFSet.{u}} (ht : ∀ j, t j ∈ rndBinSeqs.{u})
    (hinc : ∀ j, t j ⊆ t (j + 1)) (hd : ∀ j, zfNat j ⊆ dom (t j))
    (hy : ∀ p, p ∈ y ↔ ∃ j, p ∈ t j) : IsPoint y := by
  have hmono : ∀ i j, i ≤ j → t i ⊆ t j := fun i j hij ↦ by
    induction hij with
    | refl => exact fun _ h ↦ h
    | step _ ih => exact fun _ h ↦ hinc _ (ih h)
  refine ⟨fun p hp ↦ ?_, fun a ha ↦ ?_⟩
  · obtain ⟨j, hj⟩ := (hy p).mp hp
    obtain ⟨n, -, hf⟩ := node_isFunc (ht j)
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hj)
    exact ZFSet.pair_mem_prod.mpr
      ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) ha, hb⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp ha
    obtain ⟨b, hb⟩ := mem_dom.mp (hd (n + 1) (zfNat_mem_iff.mpr n.lt_succ_self))
    refine ⟨b, (hy _).mpr ⟨_, hb⟩, fun c hc ↦ ?_⟩
    obtain ⟨j, hj⟩ := (hy _).mp hc
    exact (finSeqs_isFunction (node_fin (ht (max j (n + 1))))).2 _ _ _
      (hmono _ _ (le_max_left _ _) hj) (hmono _ _ (le_max_right _ _) hb)

/-- Two incomparable extensions of a node pass through a splitting node above it. -/
theorem split_of_incomparable (hT : ∀ v ∈ T, ∀ w ∈ rndBinSeqs.{u}, w ⊆ v → w ∈ T)
    (hs : T ⊆ rndBinSeqs.{u}) (ht : t ∈ rndBinSeqs.{u}) (hv : v ∈ T) (hw : w ∈ T)
    (htv : t ⊆ v) (htw : t ⊆ w) (h₁ : ¬v ⊆ w) (h₂ : ¬w ⊆ v) :
    ∃ u ∈ T, t ⊆ u ∧ SacksSplit T u := by
  obtain ⟨u, hu, huv, huw, h⟩ := exists_branch_of_incomparable (hs hv) (hs hw) h₁ h₂
  have hu0 := snoc_mem_rndBinSeqs hu empty_mem_zfNat_two
  have hu1 := snoc_mem_rndBinSeqs hu zfNat_one_mem_two
  have hsplit : SacksSplit T u := by
    rcases h with ⟨h, h'⟩ | ⟨h, h'⟩
    · exact ⟨hT _ hv _ hu0 h, hT _ hw _ hu1 h'⟩
    · exact ⟨hT _ hw _ hu0 h', hT _ hv _ hu1 h⟩
  have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  have h1 : zfNat.{u} 1 ∈ ZFSet.omega.{u} := zfNat_mem_omega 1
  refine ⟨u, hT _ hv _ hu huv, ?_, hsplit⟩
  have key : ∀ a b : ZFSet.{u}, a ∈ ZFSet.omega.{u} → b ∈ ZFSet.omega.{u} → a ≠ b →
      snoc u a ∈ rndBinSeqs.{u} → snoc u b ∈ rndBinSeqs.{u} → snoc u a ⊆ v → snoc u b ⊆ w →
      t ⊆ u := by
    intro a b ha hb hab hua hub hav hbw
    rcases node_comparable (finSeqs_isFunction (node_fin (hs hv))) ht hua htv hav with h | h
    · rcases (subset_snoc_iff (node_fin ht) (node_fin hu) ha).mp h with rfl | h
      · exact (hab ((finSeqs_isFunction (node_fin (hs hw))).2 (dom u) _ _
          (htw (mem_snoc.mpr (.inl rfl))) (hbw (mem_snoc.mpr (.inl rfl))))).elim
      · exact h
    · exact (hab ((finSeqs_isFunction (node_fin (hs hw))).2 (dom u) _ _
          (htw (h (mem_snoc.mpr (.inl rfl)))) (hbw (mem_snoc.mpr (.inl rfl))))).elim
  rcases h with ⟨h, h'⟩ | ⟨h, h'⟩
  · exact key _ _ h0 h1 empty_ne_zfNat_one hu0 hu1 h h'
  · exact key _ _ h1 h0 empty_ne_zfNat_one.symm hu1 hu0 h h'

/-- Every node of a perfect tree has arbitrarily long extensions in the tree. -/
theorem exists_long {V : Set ZFSet.{u}} (hT : IsSacksTree V T) (ht : t ∈ T)
    (n : ℕ) : ∃ v ∈ T, t ⊆ v ∧ zfNat n ⊆ dom v := by
  induction n with
  | zero => exact ⟨t, ht, fun _ h ↦ h, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  | succ n ih =>
    obtain ⟨v, hv, htv, hd⟩ := ih
    obtain ⟨w, hw, hvw, h, -⟩ := hT.exists_split hv
    refine ⟨_, h, fun _ h ↦ subset_snoc _ _ (hvw (htv h)), ?_⟩
    rw [dom_snoc (hT.subset_finSeqs hw) (show ∅ ∈ ZFSet.omega from zfNat_mem_omega 0)]
    obtain ⟨m, hm, -⟩ := node_isFunc (hT.2.1 hw)
    have h := hm ▸ (fun _ h ↦ finSeqs_subset_dom_of_subset hvw (hd h) : zfNat n ⊆ dom w)
    rw [hm]
    exact zfNat_subset_iff.mpr (Nat.succ_le_succ (zfNat_subset_iff.mp h))

end TopologyByExample.Forcing.PartitionForcing
