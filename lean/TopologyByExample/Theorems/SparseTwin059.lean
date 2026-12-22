/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import TopologyByExample.Theorems.Paracompactness
import Batteries.Linter.Basic
import Batteries.Linter.Misc
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin059`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CountablyParacompactSeparation
section _Consolidated_001

/-!
# Separating closed discrete sets in countably paracompact spaces

In a Hausdorff countably paracompact space every countable closed discrete set is separated by
pairwise disjoint open sets. Combined with Fleissner's form of Jones's lemma
(`IsClosed.not_countablyParacompactSpace_of_continuum_le_mk`: a closed discrete subset of a
separable countably paracompact space has cardinality less than `𝔠`), this shows that under the
continuum hypothesis every closed discrete subset of a separable Hausdorff countably paracompact
space is countable and separated.

## Main statements

* `TopologyByExample.CountablyParacompactSpace.exists_pairwise_disjoint_of_countable`: a countable
  closed discrete set in a Hausdorff countably paracompact space is separated.
* `IsClosed.mk_lt_continuum_of_countablyParacompactSpace`: a closed discrete subset of a separable
  countably paracompact space has cardinality less than `𝔠`.
* `TopologyByExample.CountablyParacompactSpace.exists_pairwise_disjoint_of_separableSpace_of_ch`:
  under `𝔠 = ℵ₁`, every closed discrete subset of a separable Hausdorff countably paracompact space
  is separated.

## Tags

countably paracompact, collectionwise Hausdorff, closed discrete, continuum hypothesis

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal

universe u

variable {X : Type u} [TopologicalSpace X]

/-- **Fleissner's lemma.** A closed discrete subset of a separable countably paracompact space has
cardinality less than `𝔠`. -/
theorem IsClosed.mk_lt_continuum_of_countablyParacompactSpace [SeparableSpace X]
    [TopologyByExample.CountablyParacompactSpace X] {s : Set X} (hs : IsClosed s)
    [DiscreteTopology s] : #s < 𝔠 :=
  lt_of_not_ge fun h ↦ hs.not_countablyParacompactSpace_of_continuum_le_mk h inferInstance

namespace TopologyByExample.CountablyParacompactSpace

/-- In a Hausdorff countably paracompact space a countable closed discrete set `s` is separated by
pairwise disjoint open sets.

Number the points of `s` injectively by `e : s → ℕ`. The closed sets `Fₙ = {z | n ≤ e z}` decrease
to the empty set, so they enlarge to decreasing open sets `Gₙ` whose closures have empty
intersection; pick `m z` with `z ∉ cl G (m z)`, so that `e z < m z`. The neighbourhood of `z` is
`G (e z)` minus `cl G (m z)`, cut down by Hausdorff separations from the finitely many `w` with
`e w < m z`. Two such neighbourhoods are disjoint: if `m z ≤ e w` the one of `w` lies in `G (m z)`,
symmetrically if `m w ≤ e z`, and otherwise the Hausdorff separations of `z` and `w` were used. -/
theorem exists_pairwise_disjoint_of_countable [T2Space X] [CountablyParacompactSpace X]
    {s : Set X} (hs : IsClosed s) [DiscreteTopology s] (hc : s.Countable) :
    ∃ U : s → Set X, (∀ z, IsOpen (U z) ∧ (z : X) ∈ U z) ∧ Pairwise (Disjoint on U) := by
  classical
  have : Countable s := hc.to_subtype
  obtain ⟨e, he⟩ := exists_injective_nat s
  let F : ℕ → Set X := fun n ↦ Subtype.val '' {z : s | n ≤ e z}
  have hFc : ∀ n, IsClosed (F n) := fun n ↦ hs.isClosedMap_subtypeVal _ (isClosed_discrete _)
  have hFa : Antitone F := fun a b hab ↦ image_mono fun z hz ↦ hab.trans hz
  have hF : ⋂ n, F n = ∅ := eq_empty_of_forall_notMem fun y hy ↦ by
    obtain ⟨z, -, rfl⟩ := mem_iInter.1 hy 0
    obtain ⟨z', hz', hzz⟩ := mem_iInter.1 hy (e z + 1)
    obtain rfl := Subtype.val_injective hzz
    exact Nat.not_succ_le_self _ hz'
  obtain ⟨G, hGo, hFG, hGa, hG⟩ := exists_open_iInter_closure_eq_empty hFc hFa hF
  have hzG : ∀ z : s, (z : X) ∈ G (e z) := fun z ↦ hFG _ ⟨z, le_refl (e z), rfl⟩
  have hm : ∀ z : s, ∃ n, (z : X) ∉ closure (G n) := fun z ↦ by
    by_contra! h
    exact (eq_empty_iff_forall_notMem.1 hG) z (mem_iInter.2 h)
  choose m hm using hm
  have hem : ∀ z : s, e z < m z := fun z ↦ lt_of_not_ge fun h ↦
    hm z (subset_closure (hGa h (hzG z)))
  -- symmetric Hausdorff separations
  have hsep : ∀ z w : s, z ≠ w → ∃ u v : Set X, IsOpen u ∧ IsOpen v ∧ (z : X) ∈ u ∧
      (w : X) ∈ v ∧ Disjoint u v := fun z w hzw ↦
    t2_separation (Subtype.val_injective.ne hzw)
  choose! u v hu hv hzu hwv huv using hsep
  let H : s → s → Set X := fun z w ↦ u z w ∩ v w z
  have hHo : ∀ z w, z ≠ w → IsOpen (H z w) := fun z w h ↦ (hu z w h).inter (hv w z h.symm)
  have hHm : ∀ z w, z ≠ w → (z : X) ∈ H z w := fun z w h ↦ ⟨hzu z w h, hwv w z h.symm⟩
  have hHd : ∀ z w, z ≠ w → Disjoint (H z w) (H w z) := fun z w h ↦
    ((huv z w h).mono inter_subset_left inter_subset_right)
  let S : s → Set s := fun z ↦ {w | e w < m z ∧ w ≠ z}
  have hS : ∀ z, (S z).Finite := fun z ↦
    ((Set.finite_lt_nat (m z)).preimage he.injOn).subset fun w hw ↦ hw.1
  let U : s → Set X := fun z ↦ (G (e z) ∩ (closure (G (m z)))ᶜ) ∩ ⋂ w ∈ S z, H z w
  refine ⟨U, fun z ↦ ⟨?_, ?_⟩, fun z w hzw ↦ ?_⟩
  · exact ((hGo _).inter isClosed_closure.isOpen_compl).inter
      ((hS z).isOpen_biInter fun w hw ↦ hHo z w hw.2.symm)
  · exact ⟨⟨hzG z, hm z⟩, mem_iInter₂.2 fun w hw ↦ hHm z w hw.2.symm⟩
  · have hUG : ∀ z, U z ⊆ G (e z) := fun z ↦ inter_subset_left.trans inter_subset_left
    have hUc : ∀ z, U z ⊆ (closure (G (m z)))ᶜ := fun z ↦
      inter_subset_left.trans inter_subset_right
    by_cases h1 : m z ≤ e w
    · exact Disjoint.mono_left (hUc z) (disjoint_compl_left.mono_right
        ((hUG w).trans ((hGa h1).trans subset_closure)))
    by_cases h2 : m w ≤ e z
    · exact Disjoint.mono_right (hUc w) (disjoint_compl_left.mono_right
        ((hUG z).trans ((hGa h2).trans subset_closure))).symm
    have hw : w ∈ S z := ⟨lt_of_not_ge h1, hzw.symm⟩
    have hz : z ∈ S w := ⟨lt_of_not_ge h2, hzw⟩
    exact (hHd z w hzw).mono (inter_subset_right.trans (biInter_subset_of_mem hw))
      (inter_subset_right.trans (biInter_subset_of_mem hz))

/-- **Fleissner's theorem under `CH`.** Under the continuum hypothesis, every closed discrete
subset of a separable Hausdorff countably paracompact space is countable (by Fleissner's lemma) and
therefore separated by pairwise disjoint open sets. -/
theorem exists_pairwise_disjoint_of_separableSpace_of_ch [SeparableSpace X] [T2Space X]
    [CountablyParacompactSpace X] (hCH : Cardinal.continuum.{u} = ℵ₁) {s : Set X} (hs : IsClosed s)
    [DiscreteTopology s] :
    ∃ U : s → Set X, (∀ z, IsOpen (U z) ∧ (z : X) ∈ U z) ∧ Pairwise (Disjoint on U) :=
  exists_pairwise_disjoint_of_countable hs
    (le_aleph0_iff_set_countable.1 (lt_aleph_one_iff.1
      (hCH ▸ hs.mk_lt_continuum_of_countablyParacompactSpace)))

end TopologyByExample.CountablyParacompactSpace

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.Dowker
section _Consolidated_002

/-!
# Perfectly normal spaces are countably paracompact

We prove the converse of
`TopologyByExample.CountablyParacompactSpace.exists_open_iInter_closure_eq_empty` (Ishikawa's
characterisation): a space in which every decreasing sequence of closed sets with empty
intersection can be enlarged to a sequence of open sets whose closures have empty intersection is
countably paracompact. From it we deduce Dowker's theorem that a perfectly normal space is
countably paracompact. Perfect normality here is Mathlib's `PerfectlyNormalSpace` (normal, with
every closed set a `Gδ`); no separation axiom is assumed.

## Main statements

* `TopologyByExample.countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty` and
  `TopologyByExample.countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty`: Ishikawa's
  characterisation of countable paracompactness.
* `TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace`: a perfectly normal space
  is countably paracompact.

## Tags

countably paracompact, perfectly normal, Dowker, Ishikawa

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- **Ishikawa's criterion.** If every decreasing sequence of closed sets with empty intersection
is contained, term by term, in a sequence of open sets whose closures have empty intersection,
then the space is countably paracompact. -/
theorem countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
    (h : ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → Antitone F → ⋂ n, F n = ∅ →
      ∃ G : ℕ → Set X, (∀ n, IsOpen (G n)) ∧ (∀ n, F n ⊆ G n) ∧ ⋂ n, closure (G n) = ∅) :
    CountablyParacompactSpace X := by
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, by simp, by simpa using hU, locallyFinite_of_finite _, by simp⟩
  obtain ⟨u, rfl⟩ := hUc.exists_eq_range hne
  have huo : ∀ n, IsOpen (u n) := fun n ↦ hUo _ (mem_range_self n)
  have hcov : ∀ x, ∃ n, x ∈ u n := fun x ↦ by
    simpa only [sUnion_range, mem_iUnion] using (show x ∈ ⋃₀ range u from hU ▸ mem_univ x)
  -- the complements of the finite unions of the cover
  set F : ℕ → Set X := fun n ↦ (⋃ i ≤ n, u i)ᶜ
  have hFc : ∀ n, IsClosed (F n) := fun n ↦
    (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ huo i).isClosed_compl
  have hFa : Antitone F := fun m n hmn ↦
    compl_subset_compl.2 (iUnion₂_mono' fun i hi ↦ ⟨i, hi.trans hmn, subset_rfl⟩)
  have hFe : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := hcov x
    exact mem_iInter.1 hx n (mem_iUnion₂.2 ⟨n, le_rfl, hn⟩)
  obtain ⟨G, hGo, hFG, hG⟩ := h F hFc hFa hFe
  -- the refinement: `u 0`, and `u (n + 1)` cut down to the open sets `G i`, `i ≤ n`
  set W : ℕ → Set X := fun n ↦ Nat.casesOn n (u 0) fun k ↦ u (k + 1) ∩ ⋂ i ≤ k, G i
  have hWo : ∀ n, IsOpen (W n) := by
    rintro (_ | k)
    · exact huo 0
    · exact (huo _).inter ((finite_le_nat k).isOpen_biInter fun i _ ↦ hGo i)
  have hWu : ∀ n, W n ⊆ u n := by
    rintro (_ | k)
    · exact subset_rfl
    · exact inter_subset_left
  have hWf : LocallyFinite W := by
    intro x
    obtain ⟨m, hm⟩ : ∃ m, x ∉ closure (G m) := by
      by_contra! hx
      exact (eq_empty_iff_forall_notMem.1 hG) x (mem_iInter.2 hx)
    refine ⟨(closure (G m))ᶜ, isClosed_closure.isOpen_compl.mem_nhds hm,
      (finite_le_nat m).subset fun n hn ↦ ?_⟩
    rw [mem_ofPred_eq]
    by_contra! hmn
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := Nat.exists_eq_add_one.2 (by omega)
    obtain ⟨y, hyW, hy⟩ := hn
    have hyG : y ∈ ⋂ i ≤ k, G i := hyW.2
    exact hy (subset_closure (mem_iInter₂.1 hyG m (by omega)))
  refine ⟨range W, forall_mem_range.2 hWo, ?_, hWf.on_range, forall_mem_range.2 fun n ↦
    ⟨u n, mem_range_self n, hWu n⟩⟩
  refine eq_univ_of_forall fun x ↦ mem_sUnion.2 ?_
  classical
  obtain ⟨n, hxn, hmin⟩ : ∃ n, x ∈ u n ∧ ∀ j < n, x ∉ u j :=
    ⟨Nat.find (hcov x), Nat.find_spec (hcov x), fun j hj ↦ Nat.find_min (hcov x) hj⟩
  rcases n with _ | k
  · exact ⟨W 0, mem_range_self 0, hxn⟩
  · refine ⟨W (k + 1), mem_range_self (k + 1), ?_⟩
    refine ⟨hxn, mem_iInter₂.2 fun i hi ↦ hFG i ?_⟩
    refine hFa hi (mem_compl fun hx ↦ ?_)
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx
    exact hmin j (by omega) hxj

/-- **Ishikawa's characterisation.** A space is countably paracompact if and only if every
decreasing sequence of closed sets with empty intersection is contained, term by term, in a
sequence of open sets whose closures have empty intersection. -/
theorem countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty :
    CountablyParacompactSpace X ↔
      ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → Antitone F → ⋂ n, F n = ∅ →
        ∃ G : ℕ → Set X, (∀ n, IsOpen (G n)) ∧ (∀ n, F n ⊆ G n) ∧ ⋂ n, closure (G n) = ∅ := by
  refine ⟨fun _ F hFc hFa hF ↦ ?_, countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty⟩
  obtain ⟨G, hGo, hFG, -, hG⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hFc hFa hF
  exact ⟨G, hGo, hFG, hG⟩

/-- **Dowker's theorem.** A perfectly normal space is countably paracompact. Write each closed set
`F n` of a decreasing sequence with empty intersection as `⋂ k, W n k` with `W n k` open; the open
sets `H n = ⋂_{m ≤ n} W (unpair m)` contain `F n` and have empty intersection, and normality
shrinks them to open sets `G n ⊇ F n` with `closure (G n) ⊆ H n`. -/
instance (priority := 100) countablyParacompactSpace_of_perfectlyNormalSpace
    [PerfectlyNormalSpace X] : CountablyParacompactSpace X := by
  refine countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
    fun F hFc hFa hF ↦ ?_
  choose W hWo hFW using fun n ↦ (hFc n).isGδ.eq_iInter_nat
  set H : ℕ → Set X := fun n ↦ ⋂ m ≤ n, W (Nat.unpair m).1 (Nat.unpair m).2
  have hHo : ∀ n, IsOpen (H n) := fun n ↦
    (finite_le_nat n).isOpen_biInter fun m _ ↦ hWo _ _
  have hFH : ∀ n, F n ⊆ H n := fun n ↦ subset_iInter₂ fun m hm ↦
    (hFa ((Nat.unpair_left_le m).trans hm)).trans ((hFW _).subset.trans (iInter_subset _ _))
  have hHe : ⋂ n, H n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    refine (eq_empty_iff_forall_notMem.1 hF) x (mem_iInter.2 fun i ↦ ?_)
    rw [hFW i]
    refine mem_iInter.2 fun k ↦ ?_
    have := mem_iInter₂.1 (mem_iInter.1 hx (Nat.pair i k)) (Nat.pair i k) le_rfl
    rwa [Nat.unpair_pair] at this
  choose G hGo hFG hGH using fun n ↦ normal_exists_closure_subset (hFc n) (hHo n) (hFH n)
  exact ⟨G, hGo, hFG, subset_empty_iff.1 (hHe ▸ iInter_mono hGH)⟩

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.LocallyCompactGroup
section _Consolidated_003

/-!
# Locally compact topological groups

Every weakly locally compact topological group (without any separation assumption) is paracompact
and normal: a compact neighbourhood `K` of `1` generates an open σ-compact (hence regular Lindelöf,
hence paracompact) subgroup `H`, and `G` is the disjoint union of the open left cosets of `H`.

Moreover, every σ-compact weakly locally compact topological group satisfies the countable chain
condition (every pairwise disjoint family of nonempty open sets is countable), proved by passing to
the Hausdorff quotient `G ⧸ closure {1}` and applying a left Haar measure.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter
open scoped Pointwise

namespace TopologyByExample

section LocallyCompactParacompact

variable {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- Inductive powers `S^n` of a subset `S` of a group, starting at `{1}`. -/
private def setPow (S : Set G) : ℕ → Set G
  | 0 => {1}
  | n + 1 => setPow S n * S

private theorem isCompact_setPow {S : Set G} (hS : IsCompact S) : ∀ n, IsCompact (setPow S n)
  | 0 => isCompact_singleton
  | n + 1 => (isCompact_setPow hS n).mul hS

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem one_mem_setPow {S : Set G} (h1 : (1 : G) ∈ S) : ∀ n, (1 : G) ∈ setPow S n
  | 0 => mem_singleton 1
  | n + 1 => by
      simpa only [setPow, mul_one] using Set.mul_mem_mul (one_mem_setPow h1 n) h1

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem mul_mem_setPow {S : Set G} :
    ∀ {m n : ℕ} {a b : G}, a ∈ setPow S m → b ∈ setPow S n → a * b ∈ setPow S (m + n)
  | m, 0, a, b, ha, hb => by
      rw [setPow, mem_singleton_iff] at hb
      simpa only [add_zero, hb, mul_one] using ha
  | m, n + 1, a, b, ha, hb => by
      rw [setPow] at hb
      rcases Set.mem_mul.mp hb with ⟨x, hx, y, hy, rfl⟩
      rw [← mul_assoc]
      exact Set.mul_mem_mul (mul_mem_setPow ha hx) hy

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem inv_mem_setPow {S : Set G} (hsym : ∀ x ∈ S, x⁻¹ ∈ S) :
    ∀ {n : ℕ} {a : G}, a ∈ setPow S n → a⁻¹ ∈ setPow S n
  | 0, a, ha => by
      rw [setPow, mem_singleton_iff] at ha
      simp only [setPow, ha, inv_one, mem_singleton_iff]
  | n + 1, a, ha => by
      rw [setPow] at ha
      rcases Set.mem_mul.mp ha with ⟨x, hx, y, hy, rfl⟩
      rw [mul_inv_rev]
      have hy' : y⁻¹ ∈ setPow S 1 := by
        simpa only [setPow, singleton_mul, one_mul,
            image_id'] using Set.mul_mem_mul (mem_singleton (1 : G)) (hsym y hy)
      have hx' : x⁻¹ ∈ setPow S n := inv_mem_setPow hsym hx
      simpa only [Nat.add_comm] using mul_mem_setPow hy' hx'

/-- Every weakly locally compact topological group contains an open σ-compact subgroup. -/
theorem exists_open_sigmaCompact_subgroup [WeaklyLocallyCompactSpace G] :
    ∃ H : Subgroup G, IsOpen (H : Set G) ∧ SigmaCompactSpace H := by
  obtain ⟨K, hKc, hKn⟩ := exists_compact_mem_nhds (1 : G)
  let S : Set G := K ∪ K⁻¹
  have hSc : IsCompact S := hKc.union hKc.inv
  have hSn : S ∈ 𝓝 (1 : G) := Filter.mem_of_superset hKn subset_union_left
  have h1S : (1 : G) ∈ S := mem_of_mem_nhds hSn
  have hSsym : ∀ x ∈ S, x⁻¹ ∈ S := by
    rintro x (hx | hx)
    · exact Or.inr (by simpa using hx)
    · exact Or.inl (by simpa using hx)
  let H : Subgroup G :=
    { carrier := ⋃ n : ℕ, setPow S n
      one_mem' := mem_iUnion.mpr ⟨0, one_mem_setPow h1S 0⟩
      mul_mem' := by
        rintro a b ha hb
        rcases mem_iUnion.mp ha with ⟨m, hm⟩
        rcases mem_iUnion.mp hb with ⟨n, hn⟩
        exact mem_iUnion.mpr ⟨m + n, mul_mem_setPow hm hn⟩
      inv_mem' := by
        rintro a ha
        rcases mem_iUnion.mp ha with ⟨n, hn⟩
        exact mem_iUnion.mpr ⟨n, inv_mem_setPow hSsym hn⟩ }
  have hHopen : IsOpen (H : Set G) := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    rcases mem_iUnion.mp hx with ⟨n, hn⟩
    have hxS : (fun y ↦ x * y) '' S ∈ 𝓝 x := by
      have h1 : (fun y ↦ x * y) 1 = x := mul_one x
      have hmap : Filter.map (fun y ↦ x * y) (𝓝 (1 : G)) = 𝓝 x := by
        simp only [map_mul_left_nhds, h1]
      rw [← hmap]
      exact Filter.image_mem_map hSn
    refine Filter.mem_of_superset hxS ?_
    rintro _ ⟨y, hy, rfl⟩
    exact mem_iUnion.mpr ⟨n + 1, Set.mul_mem_mul hn hy⟩
  have hHsigma : SigmaCompactSpace H := by
    refine ⟨⟨fun n ↦ (Subtype.val : H → G) ⁻¹' setPow S n, ?_, ?_⟩⟩
    · intro n
      rw [Topology.IsInducing.subtypeVal.isCompact_preimage_iff]
      · exact isCompact_setPow hSc n
      · intro x hx
        exact ⟨⟨x, mem_iUnion.mpr ⟨n, hx⟩⟩, rfl⟩
    · ext ⟨x, hx⟩
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.mp hx
  exact ⟨H, hHopen, hHsigma⟩

/-- Every weakly locally compact topological group is paracompact. -/
theorem paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
    [WeaklyLocallyCompactSpace G] : ParacompactSpace G := by
  have : RegularSpace G := @UniformSpace.to_regularSpace G (IsTopologicalGroup.rightUniformSpace G)
  obtain ⟨H, hHopen, hHsigma⟩ := exists_open_sigmaCompact_subgroup (G := G)
  have : SigmaCompactSpace H := hHsigma
  have : LindelofSpace H := inferInstance
  have : RegularSpace H := inferInstance
  have : ParacompactSpace H := ParacompactSpace.of_regularSpace_of_lindelofSpace
  rw [paracompactSpace_iff_sets]
  intro U hUo hUcov
  -- For each left coset `q : G ⧸ H`, pick a representative `g q` and refine `U` on the open coset
  -- `g q • H ≃ₜ H`.
  let rep : G ⧸ H → G := fun q ↦ Quotient.out q
  let e : (q : G ⧸ H) → H ≃ₜ ((fun h : G ↦ rep q * h) '' (H : Set G)) := fun q ↦
    { toFun := fun h ↦ ⟨rep q * h.val, ⟨h.val, h.property, rfl⟩⟩
      invFun := fun y ↦ ⟨(rep q)⁻¹ * y.val, by
        rcases y.property with ⟨h, hh, hy⟩
        simpa [← hy] using hh⟩
      left_inv := fun h ↦ by ext; simp only [inv_mul_cancel_left]
      right_inv := fun y ↦ by ext; simp only [mul_inv_cancel_left]
      continuous_toFun := (continuous_const.mul continuous_subtypeVal).subtype_mk
        (fun h ↦ ⟨h.val, h.property, rfl⟩)
      continuous_invFun := (continuous_const.mul continuous_subtypeVal).subtype_mk
        (fun y ↦ by rcases y.property with ⟨h, hh, hy⟩; simpa [← hy] using hh) }
  have hcoset_open : ∀ q : G ⧸ H, IsOpen ((fun h : G ↦ rep q * h) '' (H : Set G)) := fun q ↦
    (Homeomorph.mulLeft (rep q)).isOpenMap _ hHopen
  have hcoset_mem : ∀ x : G, x ∈ (fun h : G ↦ rep (QuotientGroup.mk x) * h) '' (H : Set G) := by
    intro x
    have hrel : QuotientGroup.leftRel H (rep (QuotientGroup.mk x)) x :=
      Quotient.exact (Quotient.out_eq (QuotientGroup.mk x))
    rw [QuotientGroup.leftRel_apply] at hrel
    exact ⟨(rep (QuotientGroup.mk x))⁻¹ * x, hrel, mul_inv_cancel_left _ _⟩
  have hcoset_disj : ∀ q₁ q₂ : G ⧸ H, q₁ ≠ q₂ →
      Disjoint ((fun h : G ↦ rep q₁ * h) '' (H : Set G))
        ((fun h : G ↦ rep q₂ * h) '' (H : Set G)) := by
    intro q₁ q₂ hne
    rw [Set.disjoint_left]
    rintro x ⟨h₁, hh₁, rfl⟩ ⟨h₂, hh₂, heq⟩
    dsimp only at heq
    apply hne
    have hq₁ : (QuotientGroup.mk (rep q₁ * h₁) : G ⧸ H) = q₁ := by
      rw [show (QuotientGroup.mk (rep q₁ * h₁) : G ⧸ H) = QuotientGroup.mk (rep q₁) from
        QuotientGroup.eq.mpr (by simpa [mul_assoc] using hh₁)]
      exact Quotient.out_eq q₁
    have hq₂ : (QuotientGroup.mk (rep q₂ * h₂) : G ⧸ H) = q₂ := by
      rw [show (QuotientGroup.mk (rep q₂ * h₂) : G ⧸ H) = QuotientGroup.mk (rep q₂) from
        QuotientGroup.eq.mpr (by simpa [mul_assoc] using hh₂)]
      exact Quotient.out_eq q₂
    rw [← hq₁, ← hq₂, heq]
  have href : ∀ q : G ⧸ H,
      ∃ V : Set (Set G),
        (∀ v ∈ V, IsOpen v ∧ v ⊆ (fun h : G ↦ rep q * h) '' (H : Set G)) ∧
        ((fun h : G ↦ rep q * h) '' (H : Set G) ⊆ ⋃₀ V) ∧
        LocallyFinite (fun v : V ↦ (v : Set G)) ∧
        (∀ v ∈ V, ∃ u ∈ U, v ⊆ u) := by
    intro q
    let f : H → G := fun h ↦ rep q * h.val
    have hf_cont : Continuous f := continuous_const.mul continuous_subtypeVal
    have hf_open : IsOpenMap f := by
      intro s hs
      have h1 : f '' s = Subtype.val '' (e q '' s) := by
        ext x
        constructor
        · rintro ⟨h, hhs, rfl⟩
          exact ⟨e q h, ⟨h, hhs, rfl⟩, rfl⟩
        · rintro ⟨_, ⟨h, hhs, rfl⟩, rfl⟩
          exact ⟨h, hhs, rfl⟩
      rw [h1]
      exact (hcoset_open q).isOpenMap_subtypeVal _ ((e q).isOpenMap s hs)
    let Uq : Set (Set H) := (fun u ↦ f ⁻¹' u) '' U
    have hUqo : ∀ w ∈ Uq, IsOpen w := by
      rintro _ ⟨u, hu, rfl⟩
      exact (hUo u hu).preimage hf_cont
    have hUqcov : ⋃₀ Uq = univ := by
      ext h
      simp only [mem_sUnion, mem_univ, iff_true, Uq]
      have : f h ∈ ⋃₀ U := by rw [hUcov]; trivial
      rcases mem_sUnion.mp this with ⟨u, hu, hfu⟩
      exact ⟨f ⁻¹' u, ⟨u, hu, rfl⟩, hfu⟩
    obtain ⟨W, hWo, hWcov, hWlf, hWref⟩ := paracompactSpace_iff_sets.mp ‹ParacompactSpace H›
      Uq hUqo hUqcov
    let V : Set (Set G) := (fun w ↦ f '' w) '' W
    refine ⟨V, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨w, hw, rfl⟩
      refine ⟨hf_open w (hWo w hw), ?_⟩
      rintro _ ⟨h, -, rfl⟩
      exact ⟨h.val, h.property, rfl⟩
    · rintro _ ⟨h, hh, rfl⟩
      have hmem : (⟨h, hh⟩ : H) ∈ ⋃₀ W := by rw [hWcov]; trivial
      rcases mem_sUnion.mp hmem with ⟨w, hw, hhw⟩
      exact mem_sUnion.mpr ⟨f '' w, ⟨w, hw, rfl⟩, ⟨⟨h, hh⟩, hhw, rfl⟩⟩
    · intro x
      by_cases hx : x ∈ (fun h : G ↦ rep q * h) '' (H : Set G)
      · rcases hx with ⟨h, hh, rfl⟩
        obtain ⟨t, ht, htf⟩ := hWlf ⟨h, hh⟩
        refine ⟨f '' t, hf_open.image_mem_nhds ht, ?_⟩
        -- Map each `v ∈ V` meeting `f '' t` back to a witness `w ∈ W` meeting `t`.
        have hsub : {v : V | ((v : Set G) ∩ f '' t).Nonempty} ⊆
            (fun w : W ↦ (⟨f '' (w : Set H), ⟨w.val, w.property, rfl⟩⟩ : V)) ''
              {w : W | ((w : Set H) ∩ t).Nonempty} := by
          rintro ⟨v, hv⟩ ⟨y, hyv, ⟨h', hh't, rfl⟩⟩
          rcases hv with ⟨w, hw, rfl⟩
          refine ⟨⟨w, hw⟩, ?_, rfl⟩
          rcases hyv with ⟨h'', hh''w, hfeq⟩
          have heq : h'' = h' := by
            ext
            exact mul_left_cancel hfeq
          exact ⟨h', heq ▸ hh''w, hh't⟩
        exact (htf.image _).subset hsub
      · let qx : G ⧸ H := QuotientGroup.mk x
        have hqne : qx ≠ q := by
          intro heq
          apply hx
          rw [← heq]
          exact hcoset_mem x
        refine ⟨(fun h : G ↦ rep qx * h) '' (H : Set G),
          (hcoset_open qx).mem_nhds (hcoset_mem x), ?_⟩
        refine Set.finite_empty.subset ?_
        rintro ⟨v, hv⟩ ⟨y, hyv, hyx⟩
        rcases hv with ⟨w, hw, rfl⟩
        rcases hyv with ⟨h, -, rfl⟩
        exact Set.disjoint_left.mp (hcoset_disj qx q hqne) hyx ⟨h.val, h.property, rfl⟩
    · rintro _ ⟨w, hw, rfl⟩
      rcases hWref w hw with ⟨_, ⟨u, hu, rfl⟩, hwu⟩
      exact ⟨u, hu, image_subset_iff.mpr hwu⟩
  choose V hVo hVcov hVlf hVref using href
  let V_all : Set (Set G) := ⋃ q : G ⧸ H, V q
  refine ⟨V_all, ?_, ?_, ?_, ?_⟩
  · intro v hv
    rcases mem_iUnion.mp hv with ⟨q, hqv⟩
    exact (hVo q v hqv).1
  · ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    have hx := hVcov (QuotientGroup.mk x) (hcoset_mem x)
    rcases mem_sUnion.mp hx with ⟨v, hv, hxv⟩
    exact ⟨v, mem_iUnion.mpr ⟨QuotientGroup.mk x, hv⟩, hxv⟩
  · intro x
    let qx : G ⧸ H := QuotientGroup.mk x
    obtain ⟨t, ht, htf⟩ := hVlf qx x
    let t' : Set G := t ∩ ((fun h : G ↦ rep qx * h) '' (H : Set G))
    have ht' : t' ∈ 𝓝 x := Filter.inter_mem ht ((hcoset_open qx).mem_nhds (hcoset_mem x))
    refine ⟨t', ht', ?_⟩
    have hsub : {v : V_all | ((v : Set G) ∩ t').Nonempty} ⊆
        (fun v : V qx ↦ (⟨v.val, mem_iUnion.mpr ⟨qx, v.property⟩⟩ : V_all)) ''
          {v : V qx | ((v : Set G) ∩ t).Nonempty} := by
      rintro ⟨v, hv⟩ ⟨y, hyv, hyt, hyc⟩
      rcases mem_iUnion.mp hv with ⟨q, hqv⟩
      have hqeq : q = qx := by
        by_contra hne
        exact Set.disjoint_left.mp (hcoset_disj q qx hne) ((hVo q v hqv).2 hyv) hyc
      subst hqeq
      exact ⟨⟨v, hqv⟩, ⟨y, hyv, hyt⟩, rfl⟩
    exact (htf.image _).subset hsub
  · intro v hv
    rcases mem_iUnion.mp hv with ⟨q, hqv⟩
    exact hVref q v hqv

/-- Every weakly locally compact topological group is normal. -/
theorem normalSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
    [WeaklyLocallyCompactSpace G] : NormalSpace G := by
  have : ParacompactSpace G :=
    paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
  have : RegularSpace G := @UniformSpace.to_regularSpace G (IsTopologicalGroup.rightUniformSpace G)
  exact NormalSpace.of_paracompactSpace_r1Space

end LocallyCompactParacompact

section SigmaCompactLocallyCompactCCC

variable {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- Every σ-compact weakly locally compact topological group satisfies the countable chain
condition: every pairwise disjoint family of nonempty open sets is countable. -/
theorem countable_pairwiseDisjoint_open_of_sigmaCompact_locallyCompact_group
    [SigmaCompactSpace G] [WeaklyLocallyCompactSpace G]
    (S : Set (Set G)) (hSo : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hSdisj : S.PairwiseDisjoint id) : S.Countable := by
  have : RegularSpace G := @UniformSpace.to_regularSpace G (IsTopologicalGroup.rightUniformSpace G)
  -- Quotient by the closed normal subgroup `N = closure {1}` to obtain a Hausdorff σ-compact
  -- locally compact topological group `Q`.
  let N : Subgroup G := (⊥ : Subgroup G).topologicalClosure
  have : N.Normal := Subgroup.is_normal_topologicalClosure (⊥ : Subgroup G)
  have hNclosed : IsClosed (N : Set G) := Subgroup.isClosed_topologicalClosure (⊥ : Subgroup G)
  let Q := G ⧸ N
  let q : G →* Q := QuotientGroup.mk' N
  have hq_cont : Continuous q := QuotientGroup.continuous_mk
  have hq_surj : Function.Surjective q := QuotientGroup.mk'_surjective N
  have hq_open : IsOpenMap q := QuotientGroup.isOpenMap_coe
  have : T1Space Q := by
    refine ⟨fun y ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hq_surj y
    rw [← isOpen_compl_iff]
    have hpre : q ⁻¹' ({q x}ᶜ) = ((fun z ↦ x * z) '' (N : Set G))ᶜ := by
      ext z
      simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, mem_image, SetLike.mem_coe, q]
      constructor
      · intro hne ⟨n, hn, hxz⟩
        apply hne
        rw [← hxz]
        exact (QuotientGroup.eq.mpr (by simpa [mul_assoc] using hn)).symm
      · intro h hx
        apply h
        have hmem : x⁻¹ * z ∈ N := QuotientGroup.eq.mp hx.symm
        exact ⟨x⁻¹ * z, hmem, mul_inv_cancel_left x z⟩
    have hpre_open : IsOpen (q ⁻¹' ({q x}ᶜ)) := by
      rw [hpre, isOpen_compl_iff]
      exact (Homeomorph.mulLeft x).isClosedMap _ hNclosed
    have hq_eq : {q x}ᶜ = q '' (q ⁻¹' ({q x}ᶜ)) := (hq_surj.image_preimage _).symm
    rw [hq_eq]
    exact hq_open _ hpre_open
  have : RegularSpace Q := @UniformSpace.to_regularSpace Q (IsTopologicalGroup.rightUniformSpace Q)
  have : T2Space Q := inferInstance
  have : SigmaCompactSpace Q :=
    ⟨⟨fun n ↦ q '' compactCovering G n,
      fun n ↦ (isCompact_compactCovering G n).image hq_cont, by
        rw [← image_iUnion, iUnion_compactCovering, image_univ, hq_surj.range_eq]⟩⟩
  have : WeaklyLocallyCompactSpace Q := by
    refine ⟨fun y ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hq_surj y
    obtain ⟨K, hKc, hKn⟩ := exists_compact_mem_nhds x
    exact ⟨q '' K, hKc.image hq_cont, hq_open.image_mem_nhds hKn⟩
  -- Every open subset of `G` is saturated with respect to `q`.
  have hsat : ∀ {U : Set G}, IsOpen U → q ⁻¹' (q '' U) = U := by
    intro U hUo
    ext x
    constructor
    · rintro ⟨y, hyU, hxy⟩
      have hdiv : y⁻¹ * x ∈ closure ({1} : Set G) := by
        have hmem : y⁻¹ * x ∈ (N : Set G) := QuotientGroup.eq.mp hxy
        rw [show (N : Set G) = closure ({1} : Set G) by
          simp [N, Subgroup.topologicalClosure_coe, Subgroup.coe_bot]] at hmem
        exact hmem
      have hspec : (1 : G) ⤳ (y⁻¹ * x) := specializes_iff_mem_closure.mpr hdiv
      have hinsep : Inseparable (1 : G) (y⁻¹ * x) := hspec.inseparable
      have hinsep' : Inseparable y x := by
        simpa using hinsep.map (continuous_const.mul continuous_id : Continuous (fun z : G ↦ y * z))
      exact (hinsep'.mem_open_iff hUo).mp hyU
    · exact fun hx ↦ ⟨x, hx, rfl⟩
  -- Push the family `S` forward to a pairwise disjoint family of nonempty open sets in `Q`.
  let : MeasurableSpace Q := borel Q
  have : BorelSpace Q := ⟨rfl⟩
  let μ : MeasureTheory.Measure Q := MeasureTheory.Measure.haar
  have hchoose : ∀ s : S,
      ∃ p : ℕ × ℕ,
        (1 : ENNReal) / ((p.2 + 1 : ℕ) : ENNReal) ≤
          μ (q '' (s : Set G) ∩ compactCovering Q p.1) := by
    intro s
    have hs_open : IsOpen (q '' (s : Set G)) := hq_open _ (hSo s.val s.property).1
    have hs_ne : (q '' (s : Set G)).Nonempty := (hSo s.val s.property).2.image q
    have hpos : 0 < μ (q '' (s : Set G)) := hs_open.measure_pos μ hs_ne
    have hcov : q '' (s : Set G) ⊆ ⋃ n : ℕ, q '' (s : Set G) ∩ compactCovering Q n := by
      intro y hy
      have hy' : y ∈ ⋃ n : ℕ, compactCovering Q n := by rw [iUnion_compactCovering]; trivial
      rcases mem_iUnion.mp hy' with ⟨n, hn⟩
      exact mem_iUnion.mpr ⟨n, hy, hn⟩
    have hex_n : ∃ n : ℕ, 0 < μ (q '' (s : Set G) ∩ compactCovering Q n) := by
      by_contra hall
      push Not at hall
      have hzero : μ (q '' (s : Set G)) ≤ 0 := by
        calc μ (q '' (s : Set G))
            ≤ μ (⋃ n : ℕ, q '' (s : Set G) ∩ compactCovering Q n) :=
              MeasureTheory.measure_mono hcov
          _ ≤ ∑' n : ℕ, μ (q '' (s : Set G) ∩ compactCovering Q n) :=
              MeasureTheory.measure_iUnion_le _
          _ = 0 := by
              simp only [fun n ↦ nonpos_iff_eq_zero.mp (hall n), tsum_zero]
      exact (not_le_of_gt hpos) hzero
    rcases hex_n with ⟨n, hn⟩
    obtain ⟨k, hk⟩ := ENNReal.exists_inv_nat_lt hn.ne'
    refine ⟨(n, k), ?_⟩
    have hk' : (1 : ENNReal) / ((k + 1 : ℕ) : ENNReal) ≤ (k : ENNReal)⁻¹ := by
      rw [one_div]
      exact ENNReal.inv_le_inv.mpr (by exact_mod_cast Nat.le_succ k)
    exact hk'.trans hk.le
  choose f hf using hchoose
  -- Each fiber `f ⁻¹' {(n, k)}` is finite because `μ (compactCovering Q n) < ⊤`.
  have hfib : ∀ p : ℕ × ℕ, (f ⁻¹' {p}).Finite := by
    intro ⟨n, k⟩
    by_contra hinf
    rw [Set.not_finite] at hinf
    have hKfin : μ (compactCovering Q n) < ⊤ :=
      (isCompact_compactCovering Q n).measure_lt_top
    obtain ⟨m, hm⟩ := ENNReal.exists_nat_gt
      (ENNReal.mul_ne_top hKfin.ne (by simp : ((k + 1 : ℕ) : ENNReal) ≠ ⊤))
    obtain ⟨T, hTsub, hTcard⟩ := hinf.exists_subset_card_eq m
    have hTdisj :
        (T : Set S).PairwiseDisjoint (fun s : S ↦ q '' (s : Set G) ∩ compactCovering Q n) := by
      intro s₁ _ s₂ _ hne
      rw [Function.onFun, Set.disjoint_left]
      rintro y ⟨⟨x₁, hx₁, rfl⟩, _⟩ ⟨⟨x₂, hx₂, heq⟩, _⟩
      have hx₁' : x₁ ∈ (s₂ : Set G) := by
        rw [← hsat (hSo s₂.val s₂.property).1]
        exact ⟨x₂, hx₂, heq⟩
      exact Set.disjoint_left.mp (hSdisj s₁.property s₂.property (Subtype.coe_ne_coe.mpr hne))
        hx₁ hx₁'
    have hTmeas : ∀ s ∈ T, MeasurableSet (q '' (s : Set G) ∩ compactCovering Q n) := fun s _ ↦
      (hq_open _ (hSo s.val s.property).1).measurableSet.inter
        (isCompact_compactCovering Q n).isClosed.measurableSet
    have hsum :
        (∑ s ∈ T, μ (q '' (s : Set G) ∩ compactCovering Q n)) ≤ μ (compactCovering Q n) := by
      rw [← MeasureTheory.measure_biUnion_finset hTdisj hTmeas]
      exact MeasureTheory.measure_mono (Set.iUnion₂_subset fun _ _ ↦ inter_subset_right)
    have hlb :
        ∀ s ∈ T, (1 : ENNReal) / ((k + 1 : ℕ) : ENNReal) ≤
          μ (q '' (s : Set G) ∩ compactCovering Q n) := by
      intro s hs
      have hfs : f s = (n, k) := hTsub hs
      have hspec := hf s
      rw [hfs] at hspec
      exact hspec
    have hcard_lb :
        (m : ENNReal) * ((1 : ENNReal) / ((k + 1 : ℕ) : ENNReal)) ≤ μ (compactCovering Q n) := by
      calc (m : ENNReal) * ((1 : ENNReal) / ((k + 1 : ℕ) : ENNReal))
          = ∑ _s ∈ T, ((1 : ENNReal) / ((k + 1 : ℕ) : ENNReal)) := by simp only [Nat.cast_add,
              Nat.cast_one, one_div, Finset.sum_const, hTcard, nsmul_eq_mul]
        _ ≤ ∑ s ∈ T, μ (q '' (s : Set G) ∩ compactCovering Q n) := Finset.sum_le_sum hlb
        _ ≤ μ (compactCovering Q n) := hsum
    have hle : (m : ENNReal) ≤ μ (compactCovering Q n) * ((k + 1 : ℕ) : ENNReal) := by
      have hkpos : ((k + 1 : ℕ) : ENNReal) ≠ 0 := by positivity
      have hktop : ((k + 1 : ℕ) : ENNReal) ≠ ⊤ := by simp only [Nat.cast_add, Nat.cast_one, ne_eq,
          ENNReal.add_eq_top, ENNReal.natCast_ne_top, ENNReal.one_ne_top, or_self,
          not_false_eq_true]
      calc (m : ENNReal)
          = (m : ENNReal) * ((1 : ENNReal) / ((k + 1 : ℕ) : ENNReal)) *
              ((k + 1 : ℕ) : ENNReal) := by
            rw [mul_assoc, one_div, ENNReal.inv_mul_cancel hkpos hktop, mul_one]
        _ ≤ μ (compactCovering Q n) * ((k + 1 : ℕ) : ENNReal) := by
            gcongr
    exact (not_le_of_gt hm) hle
  have hS_countable : Countable S := by
    have hunion : (univ : Set S) = ⋃ p : ℕ × ℕ, f ⁻¹' {p} := by
      ext s; simp only [mem_univ, mem_iUnion, mem_preimage, mem_singleton_iff, exists_eq']
    have hcu : (univ : Set S).Countable := by
      rw [hunion]
      exact Set.countable_iUnion fun p ↦ (hfib p).countable
    exact Set.countable_univ_iff.mp hcu
  exact Set.countable_coe_iff.mp hS_countable

end SigmaCompactLocallyCompactCCC

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.Morita.MichaelType
section _Consolidated_004

/-!
# Michael-type spaces: a metric space with a subset made isolated

For a topological space `M` and a set `A ⊆ M`, the space `TopologyByExample.Morita.MichaelType M A`
has the points of `M` and the topology generated by the open sets of `M` together with all subsets
of `A`. Thus each point of `A` is isolated, while each point outside `A` keeps its neighbourhoods
from `M`. The Michael line is the case `M = ℝ`, `A` the irrationals.

## Main definitions

* `TopologyByExample.Morita.MichaelType`: the space.
* `TopologyByExample.Morita.MichaelType.toM`: the identity map to `M`.

## Main statements

* `MichaelType.nhds_of_mem`, `MichaelType.nhds_of_notMem`: the neighbourhood filters.
* `MichaelType.isOpen_preimage`, `MichaelType.isOpen_singleton`, `MichaelType.isOpen_of_subset`:
  open sets of `M`, singletons of points of `A` and subsets of `A` are open.
* `MichaelType.instT2Space` (for Hausdorff `M`), `MichaelType.instParacompactSpace` (for
  pseudometrizable `M`); hence, for a metric space `M`, the space is normal (Mathlib's instance
  for paracompact Hausdorff spaces) and countably paracompact
  (`MichaelType.countablyParacompactSpace`).
* `MichaelType.not_normalSpace_prod`: if `A` is not an `F_σ` subset of the metric space `M`, the
  product of the metric space `A` (with the subspace topology of `M`) with `MichaelType M A` is
  not normal. The diagonal `{(a, a)}` and the set of pairs whose second coordinate lies outside
  `A` are disjoint closed sets that cannot be separated.

## References

The construction and the non-normality argument are due to E. Michael (*The product of a normal
space and a metric space need not be normal*, Bull. Amer. Math. Soc. 69 (1963), 375–376), in the
case of the irrationals in the real line; that paper was not read for this file. The
generalisation to a subset of a metric space that is not `F_σ` is standard, but no source for it
was read. The proofs here are our own reconstruction of these classical arguments.

The paracompactness proof is adapted from the proof of
`TopologyByExample.MichaelLine.paracompactSpace_subtype` in `TopologyByExample.Spaces.MichaelLine`
(written by Claude, Anthropic's AI model, under the direction of David R. MacIver), specialised
from subspaces of the Michael line to the whole space and generalised from the irrationals in `ℝ`
to an arbitrary subset of a pseudometrizable space.

This file is part of the infrastructure for Morita's implication M(b) ⇒ M(c)
(`TopologyByExample.OpenProblems.Solutions.Morita.BImpliesC`), which yields M(c) (catalogue
problem TBE-OP-0066) from the proof of M(b) in
`TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace
open scoped Topology

universe u

namespace TopologyByExample.Morita

set_option linter.unusedVariables false in
/-- `M` with the points of `A` made isolated: the topology is generated by the open sets of `M`
together with all subsets of `A`. -/
@[nolint unusedArguments]
def MichaelType (M : Type u) (A : Set M) : Type u := M

namespace MichaelType

variable {M : Type u} {A : Set M}

/-- The identity map from `MichaelType M A` to `M`. -/
def toM : MichaelType M A ≃ M := Equiv.refl M

variable [TopologicalSpace M]

/-- The topology of `MichaelType M A`: the coarsest topology finer than the topology of `M` in
which every subset of `A` is open. -/
instance (A : Set M) : TopologicalSpace (MichaelType M A) :=
  induced toM inferInstance ⊓ generateFrom {s | ∀ x ∈ s, toM x ∈ A}

/-- The neighbourhood filter as the infimum of the induced one and the generated one. -/
theorem nhds_eq_inf (x : MichaelType M A) :
    𝓝 x = comap toM (𝓝 (toM x)) ⊓
      ⨅ s ∈ {s | x ∈ s ∧ s ∈ {s : Set (MichaelType M A) | ∀ y ∈ s, toM y ∈ A}}, 𝓟 s := by
  have : 𝓝 x = @nhds _ (induced toM inferInstance) x ⊓
      @nhds _ (generateFrom {s : Set (MichaelType M A) | ∀ y ∈ s, toM y ∈ A}) x :=
    nhds_inf (t₁ := induced toM inferInstance)
      (t₂ := generateFrom {s : Set (MichaelType M A) | ∀ y ∈ s, toM y ∈ A})
  rw [this, nhds_induced, nhds_generateFrom]

/-- A point of `A` is isolated. -/
theorem nhds_of_mem {x : MichaelType M A} (hx : toM x ∈ A) : 𝓝 x = pure x := by
  refine le_antisymm ?_ (pure_le_nhds x)
  rw [nhds_eq_inf, ← principal_singleton]
  refine inf_le_of_right_le (iInf₂_le {x} ⟨rfl, ?_⟩)
  rintro y rfl
  exact hx

/-- A point outside `A` has the neighbourhoods it has in `M`. -/
theorem nhds_of_notMem {x : MichaelType M A} (hx : toM x ∉ A) :
    𝓝 x = comap toM (𝓝 (toM x)) := by
  rw [nhds_eq_inf]
  refine inf_eq_left.2 (le_iInf₂ fun s hs ↦ ?_)
  exact absurd (hs.2 _ hs.1) hx

/-- A set is a neighbourhood of a point outside `A` exactly when it contains the preimage of a
neighbourhood in `M`. -/
theorem mem_nhds_of_notMem {x : MichaelType M A} (hx : toM x ∉ A) {s : Set (MichaelType M A)} :
    s ∈ 𝓝 x ↔ ∃ t ∈ 𝓝 (toM x), toM ⁻¹' t ⊆ s := by
  rw [nhds_of_notMem hx, mem_comap]

/-- The identity map to `M` is continuous. -/
@[fun_prop]
theorem continuous_toM : Continuous (toM : MichaelType M A → M) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  by_cases hx : toM x ∈ A
  · rw [ContinuousAt, nhds_of_mem hx, tendsto_pure_left]
    exact fun s hs ↦ mem_of_mem_nhds hs
  · rw [ContinuousAt, nhds_of_notMem hx]
    exact tendsto_comap

/-- The preimage of an open set of `M` is open. -/
theorem isOpen_preimage {s : Set M} (hs : IsOpen s) : IsOpen (toM ⁻¹' s : Set (MichaelType M A)) :=
  hs.preimage continuous_toM

/-- A point of `A` is isolated. -/
theorem isOpen_singleton {x : MichaelType M A} (hx : toM x ∈ A) : IsOpen ({x} : Set _) :=
  isOpen_singleton_iff_nhds_eq_pure x |>.2 (nhds_of_mem hx)

/-- Every set of points of `A` is open. -/
theorem isOpen_of_subset {s : Set (MichaelType M A)} (hs : ∀ x ∈ s, toM x ∈ A) : IsOpen s := by
  rw [← biUnion_of_singleton s]
  exact isOpen_biUnion fun x hx ↦ isOpen_singleton (hs x hx)

/-- The set of points of `A` is open. -/
theorem isOpen_setOf_mem : IsOpen {x : MichaelType M A | toM x ∈ A} :=
  isOpen_of_subset fun _ hx ↦ hx

/-- `MichaelType M A` is Hausdorff when `M` is, its topology being finer. -/
instance instT2Space [T2Space M] : T2Space (MichaelType M A) :=
  T2Space.of_injective_continuous toM.injective continuous_toM

/-- `MichaelType M A` is `T₁` when `M` is Hausdorff. -/
theorem t1Space [T2Space M] : T1Space (MichaelType M A) := inferInstance

/-- `MichaelType M A` is paracompact when `M` is pseudometrizable. Given an open cover, the open
sets of `M` whose preimages lie in a member of the cover have a union `G` containing every point
outside `A`; a locally finite refinement of this cover of the paracompact space `G`, together with
the singletons of the (isolated) points outside `G`, is a locally finite open refinement. -/
instance instParacompactSpace [PseudoMetrizableSpace M] : ParacompactSpace (MichaelType M A) := by
  refine ⟨fun α u hu hcov ↦ ?_⟩
  set E : α → Set M := fun a ↦ ⋃₀ {v : Set M | IsOpen v ∧ toM ⁻¹' v ⊆ u a}
  have hEo : ∀ a, IsOpen (E a) := fun a ↦ isOpen_sUnion fun v hv ↦ hv.1
  have hEu : ∀ a (y : MichaelType M A), toM y ∈ E a → y ∈ u a := by
    rintro a y ⟨v, hv, hy⟩
    exact hv.2 hy
  set G : Set M := ⋃ a, E a
  have hGo : IsOpen G := isOpen_iUnion hEo
  have hnA : ∀ y : MichaelType M A, toM y ∉ A → toM y ∈ G := by
    intro y hy
    obtain ⟨a, ha⟩ := mem_iUnion.1 (hcov ▸ mem_univ y)
    obtain ⟨t, ht, hts⟩ := (mem_nhds_of_notMem hy).1 ((hu a).mem_nhds ha)
    obtain ⟨w, hwt, hwo, hyw⟩ := mem_nhds_iff.1 ht
    exact mem_iUnion.2 ⟨a, w, ⟨hwo, fun z hz ↦ hts (hwt hz)⟩, hyw⟩
  -- a locally finite refinement of the cover of `G`
  have : ParacompactSpace G := by
    let := pseudoMetrizableSpacePseudoMetric G
    infer_instance
  obtain ⟨v, hvo, hvcov, hvlf, hvE⟩ := precise_refinement
    (fun a ↦ (Subtype.val ⁻¹' E a : Set G)) (fun a ↦ (hEo a).preimage continuous_subtypeVal)
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨a, ha⟩ := mem_iUnion.1 x.property
      exact mem_iUnion.2 ⟨a, ha⟩)
  set W : α → Set M := fun a ↦ Subtype.val '' v a
  have hWo : ∀ a, IsOpen (W a) := fun a ↦ hGo.isOpenMap_subtypeVal _ (hvo a)
  have hWE : ∀ a, W a ⊆ E a := by
    rintro a _ ⟨z, hz, rfl⟩
    exact hvE a hz
  have hWG : ∀ a, W a ⊆ G := by
    rintro a _ ⟨z, -, rfl⟩
    exact z.property
  -- the two families
  set t₁ : α → Set (MichaelType M A) := fun a ↦ toM ⁻¹' W a
  set t₂ : {y : MichaelType M A // toM y ∉ G} → Set (MichaelType M A) := fun p ↦ {p.val}
  have hsing : ∀ y : MichaelType M A, toM y ∉ G → IsOpen ({y} : Set (MichaelType M A)) :=
    fun y hy ↦ isOpen_singleton (not_not.1 (mt (hnA y) hy))
  refine ⟨α ⊕ {y : MichaelType M A // toM y ∉ G}, Sum.elim t₁ t₂, ?_, ?_, ?_, ?_⟩
  · rintro (a | p)
    · exact isOpen_preimage (hWo a)
    · exact hsing p.val p.property
  · refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : toM y ∈ G
    · obtain ⟨a, ha⟩ := mem_iUnion.1 (hvcov ▸ mem_univ (⟨toM y, hy⟩ : G))
      exact mem_iUnion.2 ⟨Sum.inl a, ⟨_, ha, rfl⟩⟩
    · exact mem_iUnion.2 ⟨Sum.inr ⟨y, hy⟩, rfl⟩
  · refine LocallyFinite.sumElim (fun y ↦ ?_) fun y ↦ ?_
    · by_cases hy : toM y ∈ G
      · obtain ⟨N, hN, hNf⟩ := hvlf ⟨toM y, hy⟩
        have hN' : Subtype.val '' N ∈ 𝓝 (toM y) := by
          have h : Subtype.val '' N ∈ map Subtype.val (𝓝 (⟨toM y, hy⟩ : G)) :=
            image_mem_map hN
          rwa [hGo.isOpenEmbedding_subtypeVal.map_nhds_eq] at h
        refine ⟨_, continuous_toM.continuousAt.preimage_mem_nhds hN', hNf.subset ?_⟩
        rintro a ⟨z, hz1, hz2⟩
        obtain ⟨w, hw, hwz⟩ := hz1
        obtain ⟨w', hw', hw'z⟩ := hz2
        refine ⟨w, hw, ?_⟩
        rwa [Subtype.val_injective (hwz.trans hw'z.symm)]
      · refine ⟨{y}, (hsing y hy).mem_nhds rfl, (finite_empty).subset ?_⟩
        rintro a ⟨z, hz1, rfl⟩
        exact hy (hWG a hz1)
    · by_cases hy : toM y ∈ G
      · refine ⟨_, continuous_toM.continuousAt.preimage_mem_nhds (hGo.mem_nhds hy),
          (finite_empty).subset ?_⟩
        rintro p ⟨z, rfl, hz⟩
        exact p.property hz
      · refine ⟨{y}, (hsing y hy).mem_nhds rfl, (finite_singleton ⟨y, hy⟩).subset ?_⟩
        rintro p ⟨z, rfl, hz⟩
        exact Subtype.ext (mem_singleton_iff.1 hz)
  · rintro (a | p)
    · exact ⟨a, fun y hy ↦ hEu a y (hWE a hy)⟩
    · obtain ⟨a, ha⟩ := mem_iUnion.1 (hcov ▸ mem_univ p.val)
      exact ⟨a, singleton_subset_iff.2 ha⟩

/-- For a metric space `M`, `MichaelType M A` is normal (paracompact and Hausdorff). -/
theorem normalSpace {M : Type u} [MetricSpace M] (A : Set M) : NormalSpace (MichaelType M A) :=
  inferInstance

/-- For a metric space `M`, `MichaelType M A` is countably paracompact. -/
theorem countablyParacompactSpace {M : Type u} [MetricSpace M] (A : Set M) :
    CountablyParacompactSpace (MichaelType M A) :=
  inferInstance

/-- If `A` is not an `F_σ` subset of the metric space `M`, then the product of `A`, with the
subspace topology of `M`, and `MichaelType M A` is not normal. The diagonal
`Δ = {(a, y) | a = y}` and `B = {(a, y) | y ∉ A}` are disjoint closed sets. If `U ⊇ Δ` and
`V ⊇ B` were disjoint open sets, each `a ∈ A` would have an `n(a)` such that `(x, a) ∈ U` whenever
`x ∈ A` lies within `1 / (n(a) + 1)` of `a`. Since `A` is not `F_σ`, the closure of some
`X_n = {a | n(a) = n}` meets the complement of `A` at a point `z`; a point `w ∈ A` close to `z`
gives `(w, z) ∈ V`, and then a point `a ∈ X_n` close enough to `z` gives `(w, a) ∈ U ∩ V`. -/
theorem not_normalSpace_prod {M : Type u} [MetricSpace M] (A : Set M)
    (hA : ¬ ∃ F : ℕ → Set M, (∀ n, IsClosed (F n)) ∧ (∀ n, F n ⊆ A) ∧ A ⊆ ⋃ n, F n) :
    ¬ NormalSpace (A × MichaelType M A) := by
  intro hN
  set Δ : Set (A × MichaelType M A) := {p | (p.1 : M) = toM p.2}
  set B : Set (A × MichaelType M A) := {p | toM p.2 ∉ A}
  have hΔ : IsClosed Δ :=
    isClosed_diagonal.preimage
      ((continuous_subtypeVal.comp continuous_fst).prodMk (continuous_toM.comp continuous_snd))
  have hB : IsClosed B := (isOpen_setOf_mem.preimage continuous_snd).isClosed_compl
  have hΔB : Disjoint Δ B := by
    rw [Set.disjoint_left]
    rintro p hp hpB
    exact hpB (hp ▸ p.1.property)
  obtain ⟨U, V, hU, hV, hΔU, hBV, hUV⟩ := normal_separation hΔ hB hΔB
  -- the radius function
  have hrad : ∀ a : A, ∃ n : ℕ, ∀ x : A, dist (x : M) a < 1 / (n + 1) →
      (x, (toM.symm (a : M) : MichaelType M A)) ∈ U := by
    intro a
    have hmem : U ∈ 𝓝 (a, (toM.symm (a : M) : MichaelType M A)) :=
      hU.mem_nhds (hΔU (show (a : M) = toM (toM.symm (a : M)) from rfl))
    rw [nhds_prod_eq, nhds_of_mem (x := toM.symm (a : M)) a.property] at hmem
    obtain ⟨s, hs, t, ht, hst⟩ := mem_prod_iff.1 hmem
    obtain ⟨ε, hε, hεs⟩ := Metric.mem_nhds_iff.1 hs
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine ⟨n, fun x hx ↦ hst ⟨hεs ?_, mem_pure.1 ht⟩⟩
    rw [Metric.mem_ball, Subtype.dist_eq]
    exact hx.trans hn
  choose N hNU using hrad
  set X : ℕ → Set M := fun n ↦ Subtype.val '' {a : A | N a = n}
  obtain ⟨n, z, hzX, hzA⟩ : ∃ n, ∃ z ∈ closure (X n), z ∉ A := by
    by_contra h
    push Not at h
    refine hA ⟨fun n ↦ closure (X n), fun n ↦ isClosed_closure, fun n z hz ↦ h n z hz, ?_⟩
    intro a ha
    exact mem_iUnion.2 ⟨N ⟨a, ha⟩, subset_closure ⟨⟨a, ha⟩, rfl, rfl⟩⟩
  have hn : (0 : ℝ) < 1 / (2 * (n + 1)) := by positivity
  obtain ⟨_, ⟨w, -, rfl⟩, hwz⟩ := Metric.mem_closure_iff.1 hzX _ hn
  -- `(w, z) ∈ B ⊆ V`
  have hmem : V ∈ 𝓝 (w, (toM.symm z : MichaelType M A)) := hV.mem_nhds (hBV hzA)
  rw [nhds_prod_eq, nhds_of_notMem (x := toM.symm z) hzA] at hmem
  obtain ⟨s, hs, t, ht, hst⟩ := mem_prod_iff.1 hmem
  obtain ⟨t', ht', ht't⟩ := mem_comap.1 ht
  obtain ⟨δ, hδ, hδt⟩ := Metric.mem_nhds_iff.1 ht'
  obtain ⟨_, ⟨a, ha, rfl⟩, haz⟩ :=
    Metric.mem_closure_iff.1 hzX _ (lt_min hδ hn)
  have hwa : dist (w : M) a < 1 / (n + 1) := by
    have h1 := dist_triangle_right (w : M) (a : M) z
    have h2 : dist (a : M) z < 1 / (2 * (n + 1)) := by
      rw [dist_comm]; exact haz.trans_le (min_le_right _ _)
    have h3 : dist (w : M) z < 1 / (2 * (n + 1)) := by rw [dist_comm]; exact hwz
    have h4 : (1 : ℝ) / (2 * (n + 1)) + 1 / (2 * (n + 1)) = 1 / (n + 1) := by
      field_simp; ring
    linarith
  have hU' : (w, (toM.symm (a : M) : MichaelType M A)) ∈ U := hNU a w (by rw [ha]; exact hwa)
  have hV' : (w, (toM.symm (a : M) : MichaelType M A)) ∈ V := by
    refine hst ⟨mem_of_mem_nhds hs, ht't (hδt ?_)⟩
    change (a : M) ∈ Metric.ball z δ
    rw [Metric.mem_ball, dist_comm]
    exact haz.trans_le (min_le_left _ _)
  exact Set.disjoint_left.1 hUV hU' hV'

end MichaelType

end TopologyByExample.Morita

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.PerfectOrderParacompact
section _Consolidated_005

/-!
# Linearly ordered spaces in which closed sets are `Gδ` are paracompact

Let `X` be a linear order with its order topology, and suppose every closed set of `X` is a `Gδ`
set. Then `X` is paracompact (`paracompactSpace_of_orderTopology_of_isGδ`). In particular a
perfectly normal linearly ordered space is paracompact
(`paracompactSpace_of_orderTopology_of_perfectlyNormalSpace`).

## Proof

Fix an open cover `𝒰`. Call two points *linked* when the closed interval between them is covered
by finitely many members of `𝒰`. This is an equivalence relation whose classes are convex and
open, hence also closed. It suffices to refine `𝒰` on each class `E` by a locally finite family of
open subsets of `E`, and by symmetry to do this on the part `R` of `E` to the right of a point `e`.

If `R` has a greatest element `m`, finitely many members of `𝒰` cover `[e, m]`. Otherwise `R` has
no supremum, because `E` is closed. The main step (`exists_cofinal_isWF_closed_discrete`) is that
`R` then has a cofinal, well-ordered subset `C` all of whose subsets are closed. Given `C`, write
`c⁺` for the successor of `c` in `C` and let `O c` be the set of the points of `E` that lie
below `c⁺` and strictly above every element of `C` below `c`. These sets are open, every point of
`E` lies in one of them, and `O c` meets `O c'` only when `c` and `c'` are equal or adjacent. The
traces on `O c` of finitely many members of `𝒰` covering `[e, c⁺]` form the refinement.

For the main step, take a cofinal well-ordered subset `W` of `R` and let `S` be the set of the
elements of `W` that are not limits of smaller elements of `W`; it is cofinal and relatively
discrete. Its set of accumulation points is closed, hence an intersection of open sets `Uₙ`, and
every subset of `S \ Uₙ` is closed. If some `S \ Uₙ` is cofinal we are done. Otherwise each
`S \ Uₙ` is bounded in `W`, so `W` has a countable cofinal subset, and the range of a monotone
cofinal sequence has the required properties because `R` has no supremum.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

namespace PerfectOrder

variable {X : Type*} [LinearOrder X]

/-! ### Well-ordered cofinal subsets -/

/-- Every set in a linear order has a well-ordered cofinal subset. -/
theorem exists_isWF_cofinal (R : Set X) :
    ∃ W ⊆ R, W.IsWF ∧ ∀ r ∈ R, ∃ w ∈ W, r ≤ w := by
  have hwf : WellFounded (WellOrderingRel : X → X → Prop) := WellOrderingRel.isWellOrder.wf
  refine ⟨{r | r ∈ R ∧ ∀ s ∈ R, WellOrderingRel s r → s < r}, fun r hr => hr.1, ?_, fun r hr => ?_⟩
  · refine Set.WellFoundedOn.mono' (r := WellOrderingRel) (fun a ha b hb hab => ?_)
      hwf.wellFoundedOn
    by_contra hnab
    by_cases hba : WellOrderingRel b a
    · exact (ha.2 b hb.1 hba).not_gt hab
    · exact hab.ne (Std.Trichotomous.trichotomous (r := WellOrderingRel) a b hnab hba)
  · have hne : {s | s ∈ R ∧ r ≤ s}.Nonempty := ⟨r, hr, le_rfl⟩
    refine ⟨hwf.min _ hne, ⟨(hwf.min_mem _ hne).1, fun t ht htlt => ?_⟩, (hwf.min_mem _ hne).2⟩
    by_contra hlt
    exact hwf.not_lt_min {s | s ∈ R ∧ r ≤ s} (x := t)
      ⟨ht, (hwf.min_mem _ hne).2.trans (not_lt.1 hlt)⟩ htlt

/-- A nonempty subset of a well-ordered set has a least element. -/
theorem exists_least_of_isWF {C A : Set X} (hC : C.IsWF) (hA : A ⊆ C) (hne : A.Nonempty) :
    ∃ a ∈ A, ∀ b ∈ A, a ≤ b :=
  ⟨(hC.mono hA).min hne, (hC.mono hA).min_mem hne, fun _ hb => (hC.mono hA).min_le hne hb⟩

/-- In a well-ordered set without a greatest element every element has a successor. -/
theorem exists_succ_of_isWF {C : Set X} (hC : C.IsWF) (hmax : ∀ c ∈ C, ∃ d ∈ C, c < d) :
    ∀ c ∈ C, ∃ v ∈ C, c < v ∧ ∀ u ∈ C, c < u → v ≤ u := by
  intro c hc
  obtain ⟨d, hd, hcd⟩ := hmax c hc
  obtain ⟨v, ⟨hvC, hcv⟩, hv⟩ :=
    exists_least_of_isWF hC (A := {d | d ∈ C ∧ c < d}) (fun d hd => hd.1) ⟨d, hd, hcd⟩
  exact ⟨v, hvC, hcv, fun u hu hcu => hv u ⟨hu, hcu⟩⟩

/-- The running maximum of a sequence. -/
def runMax (f : ℕ → X) : ℕ → X
  | 0 => f 0
  | n + 1 => max (runMax f n) (f (n + 1))

/-- The running maximum is monotone. -/
theorem runMax_monotone (f : ℕ → X) : Monotone (runMax f) :=
  monotone_nat_of_le_succ fun _ => le_max_left _ _

/-- A sequence is below its running maximum. -/
theorem le_runMax (f : ℕ → X) : ∀ n, f n ≤ runMax f n
  | 0 => le_rfl
  | _ + 1 => le_max_right _ _

/-- The running maximum takes values in every set containing the sequence. -/
theorem runMax_mem {f : ℕ → X} {W : Set X} (hf : ∀ n, f n ∈ W) : ∀ n, runMax f n ∈ W
  | 0 => hf 0
  | n + 1 => by
    rcases max_choice (runMax f n) (f (n + 1)) with h | h
    · exact (show runMax f (n + 1) = runMax f n from h) ▸ runMax_mem hf n
    · exact (show runMax f (n + 1) = f (n + 1) from h) ▸ hf (n + 1)

variable [TopologicalSpace X] [OrderTopology X]

/-! ### Cofinal closed discrete sets -/

/-- The strict upper bounds of a closed set form an open set. -/
theorem isOpen_setOf_forall_lt {D : Set X} (hD : IsClosed D) : IsOpen {x | ∀ d ∈ D, d < x} := by
  refine isOpen_iff_mem_nhds.2 fun x hx => ?_
  rcases D.eq_empty_or_nonempty with rfl | ⟨d₀, hd₀⟩
  · exact mem_of_superset univ_mem fun y _ d hd => absurd hd (notMem_empty d)
  · have hxD : x ∉ D := fun h => lt_irrefl x (hx x h)
    obtain ⟨l, hl, hsub⟩ :=
      exists_Ioc_subset_of_mem_nhds (hD.isOpen_compl.mem_nhds hxD) ⟨d₀, hx d₀ hd₀⟩
    refine mem_of_superset (Ioi_mem_nhds hl) fun y hy d hd => ?_
    have hdl : d ≤ l := not_lt.1 fun hld => hsub ⟨hld, (hx d hd).le⟩ hd
    exact hdl.trans_lt hy

/-- Let closed sets be `Gδ`. A nonempty set `R` with no greatest element and no supremum has a
cofinal well-ordered subset all of whose subsets are closed. -/
theorem exists_cofinal_isWF_closed_discrete (hG : ∀ s : Set X, IsClosed s → IsGδ s) {R : Set X}
    (hne : R.Nonempty) (hmax : ∀ r ∈ R, ∃ r' ∈ R, r < r')
    (hsup : ∀ b ∈ upperBounds R, ∃ b' ∈ upperBounds R, b' < b) :
    ∃ C ⊆ R, C.IsWF ∧ (∀ r ∈ R, ∃ c ∈ C, r ≤ c) ∧ ∀ D ⊆ C, IsClosed D := by
  obtain ⟨W, hWR, hWF, hWcof⟩ := exists_isWF_cofinal R
  have hWmax : ∀ w ∈ W, ∃ v ∈ W, w < v := fun w hw => by
    obtain ⟨r', hr', hlt⟩ := hmax w (hWR hw)
    obtain ⟨v, hv, hle⟩ := hWcof r' hr'
    exact ⟨v, hv, hlt.trans_le hle⟩
  choose! sc hscW hsclt hscmin using exists_succ_of_isWF hWF hWmax
  -- the elements of `W` that are not limits of smaller elements of `W`
  let S : Set X := {s | s ∈ W ∧ s ∉ closure (W ∩ Iio s)}
  have hscS : ∀ w ∈ W, sc w ∈ S := fun w hw => by
    refine ⟨hscW w hw, fun hcl => ?_⟩
    have hsub : W ∩ Iio (sc w) ⊆ Iic w := fun u hu =>
      not_lt.1 fun hwu => (hscmin w hw u hu.1 hwu).not_gt hu.2
    exact (closure_minimal hsub isClosed_Iic hcl).not_gt (hsclt w hw)
  -- a neighbourhood of `s ∈ S` meeting `W` only in `s`
  let N : X → Set X := fun s => (closure (W ∩ Iio s))ᶜ ∩ Iio (sc s)
  have hNo : ∀ s, IsOpen (N s) := fun s => isClosed_closure.isOpen_compl.inter isOpen_Iio
  have hNs : ∀ s ∈ S, s ∈ N s := fun s hs => ⟨hs.2, hsclt s hs.1⟩
  have hNW : ∀ s ∈ S, N s ∩ W ⊆ {s} := fun s hs u hu => by
    have h1 : ¬ u < s := fun h => hu.1.1 (subset_closure ⟨hu.2, h⟩)
    have h2 : ¬ s < u := fun h => (hscmin s hs.1 u hu.2 h).not_gt hu.1.2
    exact le_antisymm (not_lt.1 h2) (not_lt.1 h1)
  let V : Set X := ⋃ s ∈ S, N s
  have hVo : IsOpen V := isOpen_biUnion fun s _ => hNo s
  obtain ⟨𝒯, hTo, hTc, hH⟩ := hG (closure S ∩ Vᶜ) (isClosed_closure.inter hVo.isClosed_compl)
  -- every subset of `S \ t` is closed
  have hcd : ∀ t ∈ 𝒯, ∀ D ⊆ S \ t, IsClosed D := by
    intro t ht D hD
    refine isClosed_of_closure_subset fun x hx => ?_
    have hxS : x ∈ closure S := closure_mono (fun d hd => (hD hd).1) hx
    have hxt : x ∈ tᶜ :=
      closure_minimal (fun d hd => (hD hd).2) (hTo t ht).isClosed_compl hx
    have hxV : x ∈ V := by
      by_contra hxV
      have hmem : x ∈ ⋂₀ 𝒯 := hH ▸ (⟨hxS, hxV⟩ : x ∈ closure S ∩ Vᶜ)
      exact hxt (hmem t ht)
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hxV
    have hx' : x ∈ closure (N s ∩ D) := (hNo s).inter_closure ⟨hxs, hx⟩
    have hsub : N s ∩ D ⊆ {s} := fun u hu => hNW s hs ⟨hu.1, (hD hu.2).1.1⟩
    have hxs' : x = s := closure_minimal hsub isClosed_singleton hx'
    obtain ⟨u, hu⟩ : (N s ∩ D).Nonempty := closure_nonempty_iff.1 ⟨x, hx'⟩
    have hus : u = s := hsub hu
    rw [hxs', ← hus]
    exact hu.2
  by_cases hA : ∃ t ∈ 𝒯, ∀ w ∈ W, ∃ s ∈ S \ t, w ≤ s
  · obtain ⟨t, ht, hcof⟩ := hA
    refine ⟨S \ t, fun s hs => hWR hs.1.1, hWF.mono fun s hs => hs.1.1, fun r hr => ?_, hcd t ht⟩
    obtain ⟨w, hw, hrw⟩ := hWcof r hr
    obtain ⟨s, hs, hws⟩ := hcof w hw
    exact ⟨s, hs, hrw.trans hws⟩
  · have hB : ∀ t ∈ 𝒯, ∃ w ∈ W, ∀ s ∈ S \ t, s < w := fun t ht => by
      by_contra hcon
      refine hA ⟨t, ht, fun w hw => ?_⟩
      by_contra hw'
      exact hcon ⟨w, hw, fun s hs => not_le.1 fun hws => hw' ⟨s, hs, hws⟩⟩
    obtain ⟨w₀, hw₀⟩ : W.Nonempty := by
      obtain ⟨r, hr⟩ := hne
      obtain ⟨w, hw, -⟩ := hWcof r hr
      exact ⟨w, hw⟩
    have : Nonempty X := ⟨w₀⟩
    choose! b hbW hb using hB
    have hBcof : ∀ w ∈ W, ∃ t ∈ 𝒯, w < b t := fun w hw => by
      have hs := hscS w hw
      have hnH : sc w ∉ ⋂₀ 𝒯 := by
        rw [← hH]
        exact fun h => h.2 (mem_biUnion hs (hNs _ hs))
      obtain ⟨t, ht, hst⟩ : ∃ t ∈ 𝒯, sc w ∉ t := by
        by_contra hcon
        exact hnH fun t ht => by_contra fun hst => hcon ⟨t, ht, hst⟩
      exact ⟨t, ht, (hsclt w hw).trans (hb t ht (sc w) ⟨hs, hst⟩)⟩
    have hBne : (b '' 𝒯).Nonempty := by
      obtain ⟨t, ht, -⟩ := hBcof w₀ hw₀
      exact ⟨b t, mem_image_of_mem b ht⟩
    obtain ⟨f, hf⟩ := (hTc.image b).exists_eq_range hBne
    have hfW : ∀ n, f n ∈ W := fun n => by
      obtain ⟨t, ht, htn⟩ : f n ∈ b '' 𝒯 := hf ▸ mem_range_self n
      exact htn ▸ hbW t ht
    have hcW : ∀ n, runMax f n ∈ W := runMax_mem hfW
    have hccof : ∀ r ∈ R, ∃ n, r ≤ runMax f n := fun r hr => by
      obtain ⟨w, hw, hrw⟩ := hWcof r hr
      obtain ⟨t, ht, hwt⟩ := hBcof w hw
      obtain ⟨n, hn⟩ : b t ∈ range f := hf ▸ mem_image_of_mem b ht
      exact ⟨n, hrw.trans (hwt.le.trans (hn ▸ le_runMax f n))⟩
    refine ⟨range (runMax f), ?_, hWF.mono ?_, fun r hr => ?_, fun D hD => ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact hWR (hcW n)
    · rintro _ ⟨n, rfl⟩
      exact hcW n
    · obtain ⟨n, hn⟩ := hccof r hr
      exact ⟨runMax f n, mem_range_self n, hn⟩
    · refine isClosed_of_closure_subset fun x hx => ?_
      by_cases hxn : ∃ n, x < runMax f n
      · obtain ⟨n, hn⟩ := hxn
        have hx' : x ∈ closure (Iio (runMax f n) ∩ D) := isOpen_Iio.inter_closure ⟨hn, hx⟩
        have hfin : (Iio (runMax f n) ∩ D).Finite := by
          refine ((finite_Iio n).image (runMax f)).subset fun d hd => ?_
          obtain ⟨k, rfl⟩ := hD hd.2
          exact ⟨k, lt_of_not_ge fun hnk => (runMax_monotone f hnk).not_gt hd.1, rfl⟩
        rw [hfin.isClosed.closure_eq] at hx'
        exact hx'.2
      · have hub : x ∈ upperBounds R := fun r hr => by
          obtain ⟨n, hn⟩ := hccof r hr
          exact hn.trans (not_lt.1 fun h => hxn ⟨n, h⟩)
        obtain ⟨b', hb', hlt⟩ := hsup x hub
        have hx' : x ∈ closure (Ioi b' ∩ D) := isOpen_Ioi.inter_closure ⟨hlt, hx⟩
        have hempty : Ioi b' ∩ D = ∅ := eq_empty_of_forall_notMem fun d hd => by
          obtain ⟨k, rfl⟩ := hD hd.2
          exact (hb' (hWR (hcW k))).not_gt hd.1
        rw [hempty, closure_empty] at hx'
        exact absurd hx' (notMem_empty x)

/-! ### Linked points -/

/-- Two points are linked by `𝒰` when the closed interval between them is covered by finitely
many members of `𝒰`. -/
def FinLinked (𝒰 : Set (Set X)) (x y : X) : Prop :=
  ∃ F ⊆ 𝒰, F.Finite ∧ uIcc x y ⊆ ⋃₀ F

variable {𝒰 : Set (Set X)}

omit [TopologicalSpace X] [OrderTopology X] in
/-- Every point is linked to itself by a cover. -/
theorem FinLinked.refl (h𝒰 : ⋃₀ 𝒰 = univ) (x : X) : FinLinked 𝒰 x x := by
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (h𝒰 ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
  refine ⟨{u}, singleton_subset_iff.2 hu, finite_singleton u, ?_⟩
  rw [uIcc_self, sUnion_singleton]
  exact singleton_subset_iff.2 hxu

omit [TopologicalSpace X] [OrderTopology X] in
/-- Being linked is symmetric. -/
theorem FinLinked.symm {x y : X} (h : FinLinked 𝒰 x y) : FinLinked 𝒰 y x := by
  obtain ⟨F, hF, hfin, hcov⟩ := h
  exact ⟨F, hF, hfin, uIcc_comm x y ▸ hcov⟩

omit [TopologicalSpace X] [OrderTopology X] in
/-- Being linked is transitive. -/
theorem FinLinked.trans {x y z : X} (h₁ : FinLinked 𝒰 x y) (h₂ : FinLinked 𝒰 y z) :
    FinLinked 𝒰 x z := by
  obtain ⟨F₁, hF₁, hfin₁, h₁⟩ := h₁
  obtain ⟨F₂, hF₂, hfin₂, h₂⟩ := h₂
  refine ⟨F₁ ∪ F₂, union_subset hF₁ hF₂, hfin₁.union hfin₂,
    (uIcc_subset_uIcc_union_uIcc (b := y)).trans ?_⟩
  rw [sUnion_union]
  exact union_subset_union h₁ h₂

/-- The points linked to a given point form an open set. -/
theorem isOpen_setOf_finLinked (h𝒰o : ∀ u ∈ 𝒰, IsOpen u) (h𝒰 : ⋃₀ 𝒰 = univ) (e : X) :
    IsOpen {x | FinLinked 𝒰 e x} := by
  refine isOpen_iff_mem_nhds.2 fun x hx => ?_
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (h𝒰 ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
  refine mem_of_superset (ordConnectedComponent_mem_nhds.2 ((h𝒰o u hu).mem_nhds hxu))
    fun z hz => FinLinked.trans hx ⟨{u}, singleton_subset_iff.2 hu, finite_singleton u, ?_⟩
  rw [sUnion_singleton]
  exact mem_ordConnectedComponent.1 hz

/-- The points linked to a given point form a closed set. -/
theorem isClosed_setOf_finLinked (h𝒰o : ∀ u ∈ 𝒰, IsOpen u) (h𝒰 : ⋃₀ 𝒰 = univ) (e : X) :
    IsClosed {x | FinLinked 𝒰 e x} := by
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun x hx => ?_)
  exact mem_of_superset ((isOpen_setOf_finLinked h𝒰o h𝒰 x).mem_nhds (FinLinked.refl h𝒰 x))
    fun z hz hez => hx (FinLinked.trans hez (FinLinked.symm hz))

/-! ### Locally finite sets of sets -/

/-- A set of sets is locally finite when every point has a neighbourhood meeting only finitely
many of its members. -/
def LocFinSets (𝒱 : Set (Set X)) : Prop :=
  ∀ x, ∃ N ∈ 𝓝 x, {v | v ∈ 𝒱 ∧ (v ∩ N).Nonempty}.Finite

omit [LinearOrder X] [OrderTopology X] in
/-- A locally finite set of sets is a locally finite family. -/
theorem LocFinSets.locallyFinite {𝒱 : Set (Set X)} (h : LocFinSets 𝒱) :
    LocallyFinite fun v : 𝒱 => (v : Set X) := fun x =>
  let ⟨N, hN, hfin⟩ := h x
  ⟨N, hN, (hfin.preimage Subtype.val_injective.injOn).subset fun v hv => ⟨v.property, hv⟩⟩

omit [LinearOrder X] [OrderTopology X] in
/-- The union of two locally finite sets of sets is locally finite. -/
theorem LocFinSets.union {𝒱₁ 𝒱₂ : Set (Set X)} (h₁ : LocFinSets 𝒱₁) (h₂ : LocFinSets 𝒱₂) :
    LocFinSets (𝒱₁ ∪ 𝒱₂) := fun x => by
  obtain ⟨N₁, hN₁, hfin₁⟩ := h₁ x
  obtain ⟨N₂, hN₂, hfin₂⟩ := h₂ x
  refine ⟨N₁ ∩ N₂, inter_mem hN₁ hN₂, (hfin₁.union hfin₂).subset ?_⟩
  rintro v ⟨hv | hv, y, hyv, hy₁, hy₂⟩
  · exact Or.inl ⟨hv, y, hyv, hy₁⟩
  · exact Or.inr ⟨hv, y, hyv, hy₂⟩

/-! ### Refining a cover on one side of a point -/

/-- Let closed sets be `Gδ`, let `E` be an open and closed set and `e ∈ E`, and suppose that for
every `x ∈ E` above `e` the interval `[e, x]` is covered by finitely many members of `𝒰`. Then
the part of `E` above `e` is covered by a locally finite set of open subsets of `E`, each
contained in a member of `𝒰`. -/
theorem exists_locFinSets_half (hG : ∀ s : Set X, IsClosed s → IsGδ s)
    (h𝒰o : ∀ u ∈ 𝒰, IsOpen u) {E : Set X} (hEo : IsOpen E) (hEc : IsClosed E) {e : X}
    (he : e ∈ E) (hfin : ∀ x ∈ E, e ≤ x → ∃ F ⊆ 𝒰, F.Finite ∧ Icc e x ⊆ ⋃₀ F) :
    ∃ 𝒱 : Set (Set X), (∀ v ∈ 𝒱, IsOpen v ∧ v ⊆ E ∧ ∃ u ∈ 𝒰, v ⊆ u) ∧
      E ∩ Ici e ⊆ ⋃₀ 𝒱 ∧ LocFinSets 𝒱 := by
  have heR : e ∈ E ∩ Ici e := ⟨he, self_mem_Ici⟩
  by_cases hmax : ∃ m ∈ E ∩ Ici e, ∀ r ∈ E ∩ Ici e, r ≤ m
  · -- a greatest element: finitely many members of `𝒰` suffice
    obtain ⟨m, hm, hmle⟩ := hmax
    obtain ⟨F, hF, hFfin, hcov⟩ := hfin m hm.1 hm.2
    refine ⟨(fun u => u ∩ E) '' F, ?_, fun r hr => ?_, fun x => ?_⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact ⟨(h𝒰o u (hF hu)).inter hEo, inter_subset_right, u, hF hu, inter_subset_left⟩
    · obtain ⟨u, hu, hru⟩ := mem_sUnion.1 (hcov ⟨hr.2, hmle r hr⟩)
      exact mem_sUnion.2 ⟨u ∩ E, mem_image_of_mem _ hu, hru, hr.1⟩
    · exact ⟨univ, univ_mem, (hFfin.image _).subset fun v hv => hv.1⟩
  · have hmax' : ∀ r ∈ E ∩ Ici e, ∃ r' ∈ E ∩ Ici e, r < r' := fun r hr => by
      by_contra hcon
      exact hmax ⟨r, hr, fun r' hr' => not_lt.1 fun h => hcon ⟨r', hr', h⟩⟩
    -- no supremum, because `E ∩ Ici e` is closed
    have hsup : ∀ b ∈ upperBounds (E ∩ Ici e), ∃ b' ∈ upperBounds (E ∩ Ici e), b' < b := by
      intro b hb
      by_contra hcon
      have hlub : IsLUB (E ∩ Ici e) b :=
        ⟨hb, fun b' hb' => not_lt.1 fun h => hcon ⟨b', hb', h⟩⟩
      have hbR : b ∈ E ∩ Ici e :=
        (hEc.inter isClosed_Ici).closure_subset (hlub.mem_closure ⟨e, heR⟩)
      obtain ⟨r, hr, hlt⟩ := hmax' b hbR
      exact (hb hr).not_gt hlt
    obtain ⟨C, hCR, hCwf, hCcof, hCcd⟩ :=
      exists_cofinal_isWF_closed_discrete hG ⟨e, heR⟩ hmax' hsup
    have hCmax : ∀ c ∈ C, ∃ d ∈ C, c < d := fun c hc => by
      obtain ⟨r, hr, hlt⟩ := hmax' c (hCR hc)
      obtain ⟨d, hd, hle⟩ := hCcof r hr
      exact ⟨d, hd, hlt.trans_le hle⟩
    choose! sc hscC hsclt hscmin using exists_succ_of_isWF hCwf hCmax
    have hFex : ∀ c ∈ C, ∃ F ⊆ 𝒰, F.Finite ∧ Icc e (sc c) ⊆ ⋃₀ F := fun c hc =>
      hfin (sc c) (hCR (hscC c hc)).1 (hCR (hscC c hc)).2
    choose! F hF𝒰 hFfin hFcov using hFex
    -- the strip of `c`: the points of `E` below `sc c` and above the elements of `C` below `c`
    let O : X → Set X := fun c => E ∩ Iio (sc c) ∩ {x | ∀ d ∈ C ∩ Iio c, d < x}
    have hOo : ∀ c, IsOpen (O c) := fun c =>
      (hEo.inter isOpen_Iio).inter (isOpen_setOf_forall_lt (hCcd _ inter_subset_left))
    have hOE : ∀ c, O c ⊆ E := fun c y hy => hy.1.1
    -- every point of `E` lies in the strip of the least element of `C` above it
    have hpt : ∀ x ∈ E, ∃ c ∈ C, x ≤ c ∧ x ∈ O c := by
      intro x hx
      have hne : {c | c ∈ C ∧ x ≤ c}.Nonempty := by
        by_cases hxe : e ≤ x
        · obtain ⟨c, hc, hle⟩ := hCcof x ⟨hx, hxe⟩
          exact ⟨c, hc, hle⟩
        · obtain ⟨c, hc, hle⟩ := hCcof e heR
          exact ⟨c, hc, (not_le.1 hxe).le.trans hle⟩
      obtain ⟨c, ⟨hc, hxc⟩, hmin⟩ :=
        exists_least_of_isWF hCwf (A := {c | c ∈ C ∧ x ≤ c}) (fun c hc => hc.1) hne
      exact ⟨c, hc, hxc, ⟨hx, hxc.trans_lt (hsclt c hc)⟩,
        fun d hd => not_le.1 fun hxd => (hmin d ⟨hd.1, hxd⟩).not_gt hd.2⟩
    -- strips of non-adjacent elements are disjoint
    have hadj : ∀ c ∈ C, ∀ c' ∈ C, c < c' → (O c ∩ O c').Nonempty → c' = sc c := by
      rintro c hc c' hc' hlt ⟨y, hy, hy'⟩
      refine le_antisymm (not_lt.1 fun h => ?_) (hscmin c hc c' hc' hlt)
      exact (hy'.2 (sc c) ⟨hscC c hc, h⟩).not_gt hy.1.2
    refine ⟨{v | ∃ c ∈ C, ∃ u ∈ F c, v = u ∩ O c}, ?_, fun r hr => ?_, fun x => ?_⟩
    · rintro _ ⟨c, hc, u, hu, rfl⟩
      exact ⟨(h𝒰o u (hF𝒰 c hc hu)).inter (hOo c), fun y hy => hOE c hy.2, u, hF𝒰 c hc hu,
        inter_subset_left⟩
    · obtain ⟨c, hc, hrc, hrO⟩ := hpt r hr.1
      obtain ⟨u, hu, hru⟩ := mem_sUnion.1 (hFcov c hc ⟨hr.2, hrc.trans (hsclt c hc).le⟩)
      exact mem_sUnion.2 ⟨u ∩ O c, ⟨c, hc, u, hu, rfl⟩, hru, hrO⟩
    · by_cases hx : x ∈ E
      · obtain ⟨c₀, hc₀, -, hxO⟩ := hpt x hx
        refine ⟨O c₀, (hOo c₀).mem_nhds hxO, ?_⟩
        have hsub : {c | c ∈ C ∧ sc c = c₀}.Subsingleton := by
          intro a ha b hb
          by_contra hab
          rcases lt_or_gt_of_ne hab with h | h
          · exact ((hscmin a ha.1 b hb.1 h).trans_lt (hsclt b hb.1)).ne (ha.2.trans hb.2.symm)
          · exact ((hscmin b hb.1 a ha.1 h).trans_lt (hsclt a ha.1)).ne (hb.2.trans ha.2.symm)
        have hQfin : ({c₀, sc c₀} ∪ {c | c ∈ C ∧ sc c = c₀}).Finite :=
          (toFinite {c₀, sc c₀}).union hsub.finite
        have hQC : {c₀, sc c₀} ∪ {c | c ∈ C ∧ sc c = c₀} ⊆ C := by
          rintro c ((rfl | rfl) | hc)
          · exact hc₀
          · exact hscC _ hc₀
          · exact hc.1
        refine (hQfin.biUnion fun c hc => (hFfin c (hQC hc)).image fun u => u ∩ O c).subset ?_
        rintro _ ⟨⟨c, hc, u, hu, rfl⟩, y, hy, hy₀⟩
        refine mem_biUnion ?_ (mem_image_of_mem _ hu)
        rcases lt_trichotomy c c₀ with h | h | h
        · exact Or.inr ⟨hc, (hadj c hc c₀ hc₀ h ⟨y, hy.2, hy₀⟩).symm⟩
        · exact Or.inl (Or.inl h)
        · exact Or.inl (Or.inr (hadj c₀ hc₀ c hc h ⟨y, hy₀, hy.2⟩))
      · refine ⟨Eᶜ, hEc.isOpen_compl.mem_nhds hx, finite_empty.subset ?_⟩
        rintro _ ⟨⟨c, hc, u, hu, rfl⟩, y, hy, hyE⟩
        exact absurd (hOE c hy.2) hyE

/-! ### Refining a cover on a class of linked points -/

/-- Let closed sets be `Gδ` and let `𝒰` be an open cover. The set of the points linked to `e` is
covered by a locally finite set of open subsets of it, each contained in a member of `𝒰`. -/
theorem exists_locFinSets_class (hG : ∀ s : Set X, IsClosed s → IsGδ s)
    (h𝒰o : ∀ u ∈ 𝒰, IsOpen u) (h𝒰 : ⋃₀ 𝒰 = univ) (e : X) :
    ∃ 𝒱 : Set (Set X), (∀ v ∈ 𝒱, IsOpen v ∧ v ⊆ {x | FinLinked 𝒰 e x} ∧ ∃ u ∈ 𝒰, v ⊆ u) ∧
      {x | FinLinked 𝒰 e x} ⊆ ⋃₀ 𝒱 ∧ LocFinSets 𝒱 := by
  have hEo := isOpen_setOf_finLinked h𝒰o h𝒰 e
  have hEc := isClosed_setOf_finLinked h𝒰o h𝒰 e
  have he : e ∈ {x | FinLinked 𝒰 e x} := FinLinked.refl h𝒰 e
  obtain ⟨𝒱₁, h₁, hcov₁, hlf₁⟩ := exists_locFinSets_half hG h𝒰o hEo hEc he fun x hx hex => by
    obtain ⟨F, hF, hfin, hcov⟩ := hx
    exact ⟨F, hF, hfin, uIcc_of_le hex ▸ hcov⟩
  obtain ⟨𝒱₂, h₂, hcov₂, hlf₂⟩ :=
    exists_locFinSets_half (X := Xᵒᵈ) (𝒰 := 𝒰) (E := {x | FinLinked 𝒰 e x}) (e := e)
      hG h𝒰o hEo hEc he fun x hx hex => by
        have hx' : FinLinked 𝒰 e (OrderDual.ofDual x) := hx
        obtain ⟨F, hF, hfin, hcov⟩ := hx'
        have hxe : OrderDual.ofDual x ≤ e := hex
        refine ⟨F, hF, hfin, fun y hy => ?_⟩
        rw [uIcc_of_ge hxe] at hcov
        exact hcov ⟨hy.2, hy.1⟩
  refine ⟨𝒱₁ ∪ 𝒱₂, ?_, fun x hx => ?_, hlf₁.union hlf₂⟩
  · rintro v (hv | hv)
    · exact h₁ v hv
    · exact h₂ v hv
  · rcases le_total e x with h | h
    · exact sUnion_mono subset_union_left (hcov₁ ⟨hx, h⟩)
    · exact sUnion_mono subset_union_right (hcov₂ ⟨hx, h⟩)

end PerfectOrder

open PerfectOrder

variable {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

/-- A linear order with the order topology in which every closed set is a `Gδ` set is
paracompact. -/
theorem paracompactSpace_of_orderTopology_of_isGδ (hG : ∀ s : Set X, IsClosed s → IsGδ s) :
    ParacompactSpace X := by
  refine paracompactSpace_iff_sets.2 fun 𝒰 h𝒰o h𝒰 => ?_
  have key : ∀ E : Set X, (∃ e, E = {x | FinLinked 𝒰 e x}) → ∃ 𝒱 : Set (Set X),
      (∀ v ∈ 𝒱, IsOpen v ∧ v ⊆ E ∧ ∃ u ∈ 𝒰, v ⊆ u) ∧ E ⊆ ⋃₀ 𝒱 ∧ LocFinSets 𝒱 := by
    rintro _ ⟨e, rfl⟩
    exact exists_locFinSets_class hG h𝒰o h𝒰 e
  choose! fam hfam using key
  have hcls : ∀ e, (∀ v ∈ fam {x | FinLinked 𝒰 e x},
      IsOpen v ∧ v ⊆ {x | FinLinked 𝒰 e x} ∧ ∃ u ∈ 𝒰, v ⊆ u) ∧
      {x | FinLinked 𝒰 e x} ⊆ ⋃₀ fam {x | FinLinked 𝒰 e x} ∧
      LocFinSets (fam {x | FinLinked 𝒰 e x}) := fun e => hfam _ ⟨e, rfl⟩
  refine ⟨⋃ e, fam {x | FinLinked 𝒰 e x}, fun v hv => ?_, eq_univ_of_forall fun x => ?_,
    LocFinSets.locallyFinite fun x => ?_, fun v hv => ?_⟩
  · obtain ⟨e, hve⟩ := mem_iUnion.1 hv
    exact ((hcls e).1 v hve).1
  · obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 ((hcls x).2.1 (FinLinked.refl h𝒰 x))
    exact mem_sUnion.2 ⟨v, mem_iUnion.2 ⟨x, hv⟩, hxv⟩
  · obtain ⟨N, hN, hfin⟩ := (hcls x).2.2 x
    refine ⟨N ∩ {y | FinLinked 𝒰 x y}, inter_mem hN
      ((isOpen_setOf_finLinked h𝒰o h𝒰 x).mem_nhds (FinLinked.refl h𝒰 x)), hfin.subset ?_⟩
    rintro v ⟨hv, y, hyv, hyN, hyx⟩
    obtain ⟨e, hve⟩ := mem_iUnion.1 hv
    have hey : FinLinked 𝒰 e y := ((hcls e).1 v hve).2.1 hyv
    have hcl : {z | FinLinked 𝒰 e z} = {z | FinLinked 𝒰 x z} := by
      ext z
      exact ⟨fun h => FinLinked.trans hyx (FinLinked.trans (FinLinked.symm hey) h),
        fun h => FinLinked.trans hey (FinLinked.trans (FinLinked.symm hyx) h)⟩
    exact ⟨hcl ▸ hve, y, hyv, hyN⟩
  · obtain ⟨e, hve⟩ := mem_iUnion.1 hv
    exact ((hcls e).1 v hve).2.2

/-- A perfectly normal linearly ordered space is paracompact. -/
theorem paracompactSpace_of_orderTopology_of_perfectlyNormalSpace [PerfectlyNormalSpace X] :
    ParacompactSpace X :=
  paracompactSpace_of_orderTopology_of_isGδ fun _ hs => PerfectlyNormalSpace.closed_gdelta hs

end TopologyByExample

end
end _Consolidated_005
