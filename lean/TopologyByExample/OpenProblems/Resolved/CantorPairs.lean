/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Theorems.SeparationMore

/-!
# Unordered pairs in the Cantor set

The points of this space are the two-element subsets of the Cantor set. A neighbourhood of a pair
consists of all pairs contained in an open set that contains it. The space is compact, locally
compact, `T₁` and semiregular, but it is not a Baire space.

* If the two members of a net of pairs converge to distinct points, the net converges to that pair.
  If both converge to the same point, the net converges to every pair containing it. This gives
  compactness of the set of pairs contained in a clopen set, and hence local compactness.
* The set of pairs contained in a clopen set is regular open, because the Cantor set has no
  isolated points.
* The pairs whose members agree in the first `n` coordinates form a dense open set, and no pair
  belongs to all these sets.

A semiregular `T₁` space is semi-Hausdorff, so the space also settles TBE-OP-11314.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CantorPairs

/-- The Cantor set, as the space of binary sequences. -/
abbrev Cantor : Type := ℕ → Bool

/-- The two-element subsets of the Cantor set. -/
def Pairs : Type := {s : Set Cantor // ∃ x y, x ≠ y ∧ s = {x, y}}

/-- The pairs contained in a given set. -/
def box (U : Set Cantor) : Set Pairs := {s | s.val ⊆ U}

instance : TopologicalSpace Pairs where
  IsOpen W := ∀ s ∈ W, ∃ U, IsOpen U ∧ s ∈ box U ∧ box U ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, subset_univ _, subset_univ _⟩
  isOpen_inter := by
    rintro A B hA hB s ⟨hsA, hsB⟩
    obtain ⟨U, hU, hsU, hUA⟩ := hA s hsA
    obtain ⟨V, hV, hsV, hVB⟩ := hB s hsB
    exact ⟨U ∩ V, hU.inter hV, subset_inter hsU hsV,
      fun t ht ↦ ⟨hUA (ht.trans inter_subset_left), hVB (ht.trans inter_subset_right)⟩⟩
  isOpen_sUnion := by
    rintro S hS s ⟨A, hA, hs⟩
    obtain ⟨U, hU, hsU, hUA⟩ := hS A hA s hs
    exact ⟨U, hU, hsU, hUA.trans (subset_sUnion_of_mem hA)⟩

/-- The defining description of open sets. -/
theorem isOpen_iff {W : Set Pairs} :
    IsOpen W ↔ ∀ s ∈ W, ∃ U, IsOpen U ∧ s ∈ box U ∧ box U ⊆ W :=
  Iff.rfl

/-- The pairs contained in an open set form an open set. -/
theorem isOpen_box {U : Set Cantor} (hU : IsOpen U) : IsOpen (box U) :=
  isOpen_iff.mpr fun _ hs ↦ ⟨U, hU, hs, Subset.rfl⟩

/-- The pair of two distinct points. -/
def pair {x y : Cantor} (h : x ≠ y) : Pairs := ⟨{x, y}, x, y, h, rfl⟩

/-- A pair lies in a box when both its members lie in the set. -/
theorem pair_mem_box {x y : Cantor} (h : x ≠ y) {U : Set Cantor} :
    pair h ∈ box U ↔ x ∈ U ∧ y ∈ U := pair_subset_iff

/-- An open subset of the Cantor set contains a second point beside any given one. -/
theorem exists_ne_mem {U : Set Cantor} (hU : IsOpen U) {x : Cantor} (hx : x ∈ U) :
    ∃ y ∈ U, x ≠ y := by
  have ht : Tendsto (fun n ↦ Function.update x n (!x n)) atTop (𝓝 x) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    rw [Function.update_of_ne hn.ne]
  obtain ⟨n, hn⟩ := (ht.eventually (hU.mem_nhds hx)).exists
  refine ⟨_, hn, fun h ↦ ?_⟩
  have := congrFun h n
  simp at this

instance : T1Space Pairs := by
  refine t1Space_iff_exists_open.mpr fun s t hst ↦ ?_
  obtain ⟨z, hzt, hzs⟩ : ∃ z ∈ t.val, z ∉ s.val := by
    by_contra! h
    obtain ⟨_, x, y, hxy, rfl⟩ := s
    obtain ⟨_, u, v, huv, rfl⟩ := t
    refine hst (Subtype.ext ?_)
    have hu := h u (by simp)
    have hv := h v (by simp)
    change ({x, y} : Set Cantor) = {u, v}
    simp only [mem_insert_iff, mem_singleton_iff] at hu hv
    rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
    · exact (huv rfl).elim
    · rfl
    · exact pair_comm _ _
    · exact (huv rfl).elim
  exact ⟨box {z}ᶜ, isOpen_box isOpen_compl_singleton,
    fun _ hw he ↦ hzs (mem_singleton_iff.mp he ▸ hw), fun h ↦ h hzt rfl⟩

/-- The pairs contained in a clopen set form a regular open set. -/
theorem isRegularOpen_box {U : Set Cantor} (hU : IsClopen U) :
    interior (closure (box U)) = box U := by
  refine Subset.antisymm (fun s hs x hx ↦ ?_)
    (interior_maximal subset_closure (isOpen_box hU.isOpen))
  obtain ⟨V, hV, hsV, h⟩ := isOpen_iff.mp isOpen_interior s hs
  by_contra hxU
  obtain ⟨y, hy, hxy⟩ := exists_ne_mem (hV.inter hU.compl.isOpen) ⟨hsV hx, hxU⟩
  obtain ⟨t, ht, ht'⟩ := mem_closure_iff.mp
    (interior_subset (h ((pair_mem_box hxy).mpr ⟨hsV hx, hy.1⟩))) (box Uᶜ)
    (isOpen_box hU.compl.isOpen) ((pair_mem_box hxy).mpr ⟨hxU, hy.2⟩)
  obtain ⟨_, u, v, _, rfl⟩ := t
  exact ht (mem_insert u {v}) (ht' (mem_insert u {v}))

/-- Boxes over clopen sets form a neighbourhood basis. -/
theorem exists_isClopen {W : Set Pairs} (hW : IsOpen W) {s : Pairs} (hs : s ∈ W) :
    ∃ U, IsClopen U ∧ s ∈ box U ∧ box U ⊆ W := by
  obtain ⟨V, hV, hsV, h⟩ := isOpen_iff.mp hW s hs
  obtain ⟨_, x, y, hxy, rfl⟩ := s
  obtain ⟨A, hA, hxA, hAV⟩ := exists_isClopen_mem_of_isOpen hV (hsV (mem_insert x {y}))
  obtain ⟨B, hB, hyB, hBV⟩ := exists_isClopen_mem_of_isOpen hV
    (hsV (mem_insert_of_mem x (mem_singleton y)))
  exact ⟨A ∪ B, hA.union hB, pair_subset (Or.inl hxA) (Or.inr hyB),
    fun t ht ↦ h (ht.trans (union_subset hAV hBV))⟩

instance : SemiregularSpace Pairs where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun s W hs hW ↦ ?_
    · exact (show interior (closure s) = s from hs) ▸ isOpen_interior
    · obtain ⟨U, hU, hsU, h⟩ := exists_isClopen hW hs
      exact ⟨box U, isRegularOpen_box hU, hsU, h⟩

/-- The pairs contained in a clopen set form a compact set. -/
theorem isCompact_box {U : Set Cantor} (hU : IsClopen U) : IsCompact (box U) := by
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun F hF ↦ ?_
  have hb : box U ∈ F := le_principal_iff.mp hF
  choose p q hpq he using fun s : Pairs ↦ s.property
  have hp : p ⁻¹' U ∈ F := mem_of_superset hb fun s hs ↦ hs (he s ▸ mem_insert _ _)
  have hq : q ⁻¹' U ∈ F :=
    mem_of_superset hb fun s hs ↦ hs (he s ▸ mem_insert_of_mem _ (mem_singleton _))
  obtain ⟨x, hx, hFx⟩ := isCompact_iff_ultrafilter_le_nhds.mp hU.isClosed.isCompact (F.map p)
    (le_principal_iff.mpr hp)
  obtain ⟨y, hy, hFy⟩ := isCompact_iff_ultrafilter_le_nhds.mp hU.isClosed.isCompact (F.map q)
    (le_principal_iff.mpr hq)
  obtain ⟨z, hz, hxz, hyz⟩ : ∃ z ∈ U, x ≠ z ∧ (y = x ∨ y = z) := by
    by_cases h : y = x
    · obtain ⟨z, hz, hxz⟩ := exists_ne_mem hU.isOpen hx
      exact ⟨z, hz, hxz, Or.inl h⟩
    · exact ⟨y, hy, Ne.symm h, Or.inr rfl⟩
  refine ⟨pair hxz, (pair_mem_box hxz).mpr ⟨hx, hz⟩, fun W hW ↦ ?_⟩
  obtain ⟨O, hOW, hO, hsO⟩ := mem_nhds_iff.mp hW
  obtain ⟨V, hV, hsV, h⟩ := isOpen_iff.mp hO _ hsO
  obtain ⟨hxV, hzV⟩ := (pair_mem_box hxz).mp hsV
  have hyV : y ∈ V := by rcases hyz with rfl | rfl <;> assumption
  have h₁ : p ⁻¹' V ∈ F := hFx (hV.mem_nhds hxV)
  have h₂ : q ⁻¹' V ∈ F := hFy (hV.mem_nhds hyV)
  refine mem_of_superset (inter_mem h₁ h₂) fun s hs ↦ hOW (h ?_)
  change s.val ⊆ V
  rw [he s]
  exact pair_subset hs.1 hs.2

instance : CompactSpace Pairs :=
  ⟨by simpa [box] using isCompact_box isClopen_univ⟩

instance : LocallyCompactSpace Pairs where
  local_compact_nhds s N hN := by
    obtain ⟨W, hWN, hW, hs⟩ := mem_nhds_iff.mp hN
    obtain ⟨U, hU, hsU, h⟩ := exists_isClopen hW hs
    exact ⟨box U, (isOpen_box hU.isOpen).mem_nhds hsU, h.trans hWN, isCompact_box hU⟩

instance : SemiHausdorffSpace Pairs where
  out s t hst := by
    obtain ⟨U, hU, hs, h⟩ := exists_isClopen isOpen_compl_singleton
      (show s ∈ ({t}ᶜ : Set Pairs) from hst)
    exact ⟨box U, isRegularOpen_box hU, hs, fun ht ↦ h ht rfl⟩

/-- The pairs whose members agree in the first `n` coordinates. -/
def close (n : ℕ) : Set Pairs := {s | ∃ x, s ∈ box (PiNat.cylinder x n)}

/-- The set of pairs agreeing to a given length is open. -/
theorem isOpen_close (n : ℕ) : IsOpen (close n) :=
  isOpen_iff.mpr fun _ ⟨x, hx⟩ ↦
    ⟨_, PiNat.isOpen_cylinder (fun _ : ℕ ↦ Bool) x n, hx, fun _ ht ↦ ⟨x, ht⟩⟩

/-- The set of pairs agreeing to a given length is dense. -/
theorem dense_close (n : ℕ) : Dense (close n) := by
  refine dense_iff_inter_open.mpr ?_
  rintro W hW ⟨s, hs⟩
  obtain ⟨V, hV, hsV, h⟩ := isOpen_iff.mp hW s hs
  obtain ⟨_, x, y, _, rfl⟩ := s
  have hx := hsV (mem_insert x {y})
  obtain ⟨z, hz, hxz⟩ := exists_ne_mem
    (hV.inter (PiNat.isOpen_cylinder (fun _ : ℕ ↦ Bool) x n)) ⟨hx, PiNat.self_mem_cylinder x n⟩
  exact ⟨pair hxz, h ((pair_mem_box hxz).mpr ⟨hx, hz.1⟩),
    x, (pair_mem_box hxz).mpr ⟨PiNat.self_mem_cylinder x n, hz.2⟩⟩

/-- No pair agrees to every finite length. -/
theorem iInter_close : ⋂ n, close n = ∅ := by
  refine eq_empty_of_forall_notMem fun s hs ↦ ?_
  obtain ⟨_, x, y, hxy, rfl⟩ := s
  refine hxy (funext fun i ↦ ?_)
  obtain ⟨z, hz⟩ := mem_iInter.mp hs (i + 1)
  have h₁ := PiNat.mem_cylinder_iff.mp (hz (mem_insert x {y})) i (Nat.lt_succ_self i)
  have h₂ := PiNat.mem_cylinder_iff.mp
    (hz (mem_insert_of_mem x (mem_singleton y))) i (Nat.lt_succ_self i)
  exact h₁.trans h₂.symm

/-- The space of pairs is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace Pairs := by
  intro _
  have hd := dense_iInter_of_isOpen_nat isOpen_close dense_close
  rw [iInter_close] at hd
  obtain ⟨y, -, hy⟩ := exists_ne_mem isOpen_univ (mem_univ fun _ ↦ false)
  exact not_nonempty_empty (hd.nonempty_iff.mpr ⟨pair hy⟩)

/-- A countably compact, semiregular `T₁` space need not be a Baire space. -/
theorem exists_countablyCompact_semiregular_t1_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧ SemiregularSpace X ∧ T1Space X ∧ ¬ BaireSpace X :=
  ⟨Pairs, inferInstance, inferInstance, inferInstance, inferInstance, not_baireSpace⟩

/-- A weakly locally compact, semiregular `T₁` space need not be a Baire space. -/
theorem exists_weaklyLocallyCompact_semiregular_t1_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X),
      WeaklyLocallyCompactSpace X ∧ SemiregularSpace X ∧ T1Space X ∧ ¬ BaireSpace X :=
  ⟨Pairs, inferInstance, inferInstance, inferInstance, inferInstance, not_baireSpace⟩

/-- TBE-OP-11314: some locally compact semi-Hausdorff space is not a Baire space. -/
theorem rankedTriple0251 : FrontierMined.RankedTriple0251 :=
  ⟨Pairs, inferInstance, not_baireSpace, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CantorPairs
