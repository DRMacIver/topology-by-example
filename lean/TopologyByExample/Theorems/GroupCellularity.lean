/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.TinyBundle010
import Mathlib.Tactic.TypeStar

/-!
# Cellularity of topological groups

On a compact piece, build finite sets of representatives for increasingly
many neighbourhoods of the identity. A cluster point lets one translate the
representatives into their prescribed opens while hitting a new open set.

For a pseudocompact group, a minimal cover by translates of a small set gives
a common counting scale for a finite family of pairwise disjoint open sets.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology Filter

namespace TopologyByExample.GroupCellularity

variable {G I : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

private theorem small {W : Set G} (hw : W ∈ 𝓝 (1 : G)) (a : G) :
    ∃ V ∈ 𝓝 a, ∀ b ∈ V, ∀ c ∈ V, b⁻¹ * c ∈ W := by
  have h : (fun p : G × G ↦ p.1⁻¹ * p.2) ⁻¹' W ∈ 𝓝 (a,a) :=
    (continuous_fst.inv.mul continuous_snd).continuousAt.preimage_mem_nhds
      (by simpa using hw)
  rw [nhds_prod_eq] at h
  obtain ⟨L, hL, R, hR, hsub⟩ := mem_prod_iff.mp h
  exact ⟨L ∩ R, inter_mem hL hR, fun b hb c hc ↦ hsub (show (b,c) ∈ L ×ˢ R from ⟨hb.1,hc.2⟩)⟩

/-- Approximate a family of points in a compact set by finitely many members. -/
private theorem representatives {K : Set G} (hk : IsCompact K) (x : I → G)
    (hx : ∀ i, x i ∈ K) {W : Set G} (hw : W ∈ 𝓝 (1 : G)) :
    ∃ F : Finset I, ∀ i, ∃ j ∈ F, (x j)⁻¹ * x i ∈ W := by
  classical
  choose V hv hsmall using small hw
  obtain ⟨T, -, ht⟩ := hk.elim_nhds_subcover V fun a _ ↦ hv a
  let A := {a ∈ (T : Set G) | ∃ i, x i ∈ V a}
  have ha : A.Finite := T.finite_toSet.subset fun _ h ↦ h.1
  choose j hj using fun a : A ↦ a.property.2
  have := ha.to_subtype
  refine ⟨(finite_range j).toFinset, fun i ↦ ?_⟩
  obtain ⟨a, haT, hi⟩ := mem_iUnion₂.mp (ht (hx i))
  let b : A := ⟨a, haT, i, hi⟩
  exact ⟨j b, (finite_range j).mem_toFinset.mpr ⟨b, rfl⟩, hsmall _ _ (hj b) _ hi⟩

private theorem countable_on_compact {K : Set G} (hk : IsCompact K)
    (O : I → Set G) (ho : ∀ i, IsOpen (O i)) (hd : Pairwise (fun i j ↦ Disjoint (O i) (O j)))
    (x : I → G) (hx : ∀ i, x i ∈ O i) (hxK : ∀ i, x i ∈ K) : Countable I := by
  classical
  let := IsTopologicalGroup.rightUniformSpace G
  have hn (i) : (fun y ↦ x i * y) ⁻¹' O i ∈ 𝓝 (1 : G) :=
    (continuous_const.mul continuous_id).continuousAt.preimage_mem_nhds
      (by simpa using (ho i).mem_nhds (hx i))
  choose W hw hc hl using fun i ↦ exists_mem_nhds_isClosed_subset (hn i)
  choose r hr using fun F : Finset I ↦ representatives hk x hxK
    (show (⋂ i ∈ F, W i) ∈ 𝓝 (1 : G) from (biInter_mem F.finite_toSet).mpr fun i _ ↦ hw i)
  let A : ℕ → Finset I := Nat.rec ∅ fun _ t ↦ t ∪ r t
  have hm : Monotone A := monotone_nat_of_le_succ fun _ ↦ Finset.subset_union_left
  let J : Set I := ⋃ n : ℕ, {z : I | z ∈ A n}
  suffices univ ⊆ J from countable_univ_iff.mp
    ((countable_iUnion fun n ↦ (A n).finite_toSet.countable).mono this)
  intro i _
  by_contra hi
  choose j hj ht using fun n ↦ hr (A n) i
  have hjJ (n) : j n ∈ J := mem_iUnion.mpr ⟨n + 1, Finset.mem_union_right _ (hj n)⟩
  obtain ⟨y, -, hy⟩ := hk.isCountablyCompact.seq_clusterPt (fun n ↦ x (j n))
    (Eventually.of_forall fun n ↦ hxK _)
  let a := y⁻¹ * x i
  have ha (k : I) (hkJ : k ∈ J) : a ∈ W k := by
    obtain ⟨m, hm'⟩ := mem_iUnion.mp hkJ
    apply ((hc k).preimage
      (continuous_id.inv.mul (continuous_const (y := x i)))).mem_of_mapClusterPt hy
    filter_upwards [eventually_ge_atTop m] with n hn
    exact mem_iInter₂.mp (ht n) k (hm hn hm')
  have hf : ∀ᶠ z in 𝓝 y, z * a ∈ O i :=
    (continuous_id.mul continuous_const).continuousAt.preimage_mem_nhds
      (by simpa [a] using (ho i).mem_nhds (hx i))
  obtain ⟨n, hn⟩ := (hy.frequently hf).exists
  exact disjoint_left.mp (hd (show j n ≠ i from fun h ↦ hi (h ▸ hjJ n)))
    (hl _ (ha _ (hjJ n))) hn

/-- A σ-compact group has countable cellularity, without separation assumptions. -/
theorem sigmaCCC [SigmaCompactSpace G] (S : Set (Set G))
    (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable := by
  let L (n : ℕ) := {s ∈ S | (s ∩ compactCovering G n).Nonempty}
  have hl (n) : (L n).Countable := by
    choose x hx using fun i : L n ↦ i.property.2
    exact countable_coe_iff.mp (countable_on_compact (isCompact_compactCovering G n)
      (fun i : L n ↦ i.val) (fun i ↦ (ho i i.property.1).1)
      (fun i j h ↦ hd i.property.1 j.property.1 (fun e ↦ h (Subtype.ext e)))
      x (fun i ↦ (hx i).1) (fun i ↦ (hx i).2))
  refine (countable_iUnion hl).mono fun s hs ↦ ?_
  obtain ⟨x, hx⟩ := (ho s hs).2
  obtain ⟨n, hn⟩ := mem_iUnion.mp (show x ∈ ⋃ n, compactCovering G n by
    rw [iUnion_compactCovering]; trivial)
  exact mem_iUnion.mpr ⟨n, hs, x, hx, hn⟩

/-- The left translates of U by the elements of A cover the group. -/
private def Covers (U : Set G) (A : Finset G) : Prop :=
  ∀ x : G, ∃ a ∈ A, a⁻¹ * x ∈ U

/-- Failure of a finite cover yields an infinite locally finite family of nonempty opens. -/
private theorem finite_cover [PseudocompactSpace G] (U : Set G) (hu : IsOpen U)
    (hne : U.Nonempty) : ∃ A, Covers U A := by
  classical
  obtain ⟨x, hx⟩ := hne
  let W := (fun y ↦ x * y) ⁻¹' U
  have hw : W ∈ 𝓝 (1 : G) :=
    (continuous_const.mul continuous_id).continuousAt.preimage_mem_nhds
      (by simpa using hu.mem_nhds hx)
  obtain ⟨V, hv, hvv⟩ := small hw 1
  have h : (fun p : G × G ↦ p.1 * p.2⁻¹) ⁻¹' V ∈ 𝓝 (1,1) :=
    (continuous_fst.mul continuous_snd.inv).continuousAt.preimage_mem_nhds (by simpa using hv)
  rw [nhds_prod_eq] at h
  obtain ⟨L, hL, R, hR, hsub⟩ := mem_prod_iff.mp h
  let D := interior (L ∩ R)
  have hD : (1 : G) ∈ D := mem_interior_iff_mem_nhds.mpr (inter_mem hL hR)
  let B (a : G) := (fun y ↦ a⁻¹ * y) ⁻¹' D
  have ho (a) : IsOpen (B a) := isOpen_interior.preimage (continuous_const.mul continuous_id)
  have ha (a) : a ∈ B a := by simpa [B] using hD
  have hnear (a z : G) (h : (B a ∩ B z).Nonempty) : z⁻¹ * a ∈ V := by
    obtain ⟨y, hay, hzy⟩ := h
    have h₁ : z⁻¹ * y ∈ L := (interior_subset (show z⁻¹ * y ∈ D from hzy)).1
    have h₂ : a⁻¹ * y ∈ R := (interior_subset (show a⁻¹ * y ∈ D from hay)).2
    have hm : z⁻¹ * y * (a⁻¹ * y)⁻¹ ∈ V :=
      hsub (show (z⁻¹ * y, a⁻¹ * y) ∈ L ×ˢ R from ⟨h₁,h₂⟩)
    simpa [mul_assoc] using hm
  by_contra hn
  have hbad (t : Set G) (ht : t.Finite) : ∃ c, ∀ a ∈ t, a⁻¹ * c ∉ W := by
    by_contra! hall
    refine hn ⟨ht.toFinset.image (fun a ↦ a * x⁻¹), fun c ↦ ?_⟩
    obtain ⟨a, hat, haW⟩ := hall c
    refine ⟨_, Finset.mem_image.mpr ⟨a, ht.mem_toFinset.mpr hat, rfl⟩, ?_⟩
    simpa [W, mul_assoc] using haW
  obtain ⟨u, hsep⟩ := seq_of_forall_finite_exists hbad
  have hlf : LocallyFinite (B ∘ u) := by
    intro z
    refine ⟨B z, (ho z).mem_nhds (ha z), Set.Subsingleton.finite ?_⟩
    have hlt (m n : ℕ) (hm : (B (u m) ∩ B z).Nonempty) (hn : (B (u n) ∩ B z).Nonempty)
        (hl : m < n) : False := by
      apply hsep n (u m) ⟨m, hl, rfl⟩
      simpa [mul_assoc] using hvv _ (hnear _ _ hm) _ (hnear _ _ hn)
    intro m hm n hn
    exact le_antisymm (not_lt.mp (hlt _ _ hn hm)) (not_lt.mp (hlt _ _ hm hn))
  let := IsTopologicalGroup.rightUniformSpace G
  exact infinite_univ ((finite_nonempty_locallyFinite_open hlf fun n ↦ ho (u n)).subset
    fun n _ ↦ ⟨_, ha (u n)⟩)

/-- A finite family in one layer has size at most its covering number. -/
private theorem layer_bound (pre : ∀ U : Set G, IsOpen U → U.Nonempty → ∃ A, Covers U A)
    (O U W : I → Set G) (hd : Pairwise fun i j ↦ Disjoint (O i) (O j))
    (hw : ∀ i, W i ∈ 𝓝 (1 : G)) (hs : ∀ i, ∀ y ∈ U i, ∀ w ∈ W i, y * w ∈ O i)
    (A : I → Finset G) (hc : ∀ i, Covers (U i) (A i))
    (s : Finset I) (k : ℕ) (hk : ∀ i ∈ s, (A i).card = k) : s.card ≤ k := by
  classical
  obtain ⟨V, hv, hsmall⟩ := small
    (show (⋂ i ∈ s, W i) ∈ 𝓝 (1 : G) from (biInter_mem s.finite_toSet).mpr fun i _ ↦ hw i) 1
  let D := interior V
  have hcov : ∃ n : ℕ, ∃ T : Finset G, Covers D T ∧ T.card = n := by
    obtain ⟨T, ht⟩ := pre D isOpen_interior ⟨1, mem_interior_iff_mem_nhds.mpr hv⟩
    exact ⟨_, T, ht, rfl⟩
  obtain ⟨T, ht, hN⟩ := Nat.find_spec hcov
  have hmin (S : Finset G) (h : Covers D S) : T.card ≤ S.card :=
    hN.le.trans (Nat.find_min' hcov ⟨S,h,rfl⟩)
  let F (i : I) := T.filter fun a ↦ ∃ y ∈ U i, a⁻¹ * y ∈ D
  have hb (i) (hi : i ∈ s) : T.card ≤ k * (F i).card := by
    rw [← hk i hi, ← Finset.card_product]
    refine le_trans (hmin ((A i ×ˢ F i).image fun p ↦ p.1 * p.2) ?_) Finset.card_image_le
    intro y
    obtain ⟨a, ha, hu⟩ := hc i y
    obtain ⟨b, hb, hv⟩ := ht (a⁻¹ * y)
    have hF : b ∈ F i := Finset.mem_filter.mpr ⟨hb, _, hu, hv⟩
    refine ⟨_, Finset.mem_image.mpr ⟨(a,b), Finset.mem_product.mpr ⟨ha,hF⟩, rfl⟩, ?_⟩
    simpa [mul_assoc] using hv
  have hdis : (↑s : Set I).PairwiseDisjoint F := by
    intro i hi j hj hij
    apply Finset.disjoint_left.mpr
    intro a hai haj
    obtain ⟨_, y, hy, hy'⟩ := Finset.mem_filter.mp hai
    obtain ⟨_, z, hz, hz'⟩ := Finset.mem_filter.mp haj
    have hnear (x : G) (hx : a⁻¹ * x ∈ D) : x⁻¹ * z ∈ W i := by
      have h := mem_iInter₂.mp (hsmall _ (interior_subset hx) _ (interior_subset hz')) i hi
      simpa [mul_assoc] using h
    have hzO : z ∈ O i := by simpa using hs i _ hy _ (hnear _ hy')
    exact disjoint_left.mp (hd hij) hzO (by simpa using hs j _ hz 1 (mem_of_mem_nhds (hw j)))
  have hsum : (∑ i ∈ s, (F i).card) ≤ T.card := by
    rw [← Finset.card_biUnion hdis]
    exact Finset.card_le_card (Finset.biUnion_subset.mpr fun _ _ ↦ Finset.filter_subset _ _)
  obtain ⟨a, ha, -⟩ := ht 1
  apply Nat.le_of_mul_le_mul_right _ (Finset.card_pos.mpr ⟨a, ha⟩)
  calc
    s.card * T.card = ∑ _ ∈ s, T.card := by simp
    _ ≤ ∑ i ∈ s, k * (F i).card := Finset.sum_le_sum hb
    _ ≤ k * T.card := by rw [← Finset.mul_sum]; exact Nat.mul_le_mul_left k hsum

/-- Countable cellularity follows just from the finite translate-cover property. -/
theorem ccc_of_finite_covers
    (pre : ∀ U : Set G, IsOpen U → U.Nonempty → ∃ A, ∀ x : G, ∃ a ∈ (A : Finset G), a⁻¹ * x ∈ U)
    (S : Set (Set G)) (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  classical
  have shrink (i : S) : ∃ U W : Set G, IsOpen U ∧ U.Nonempty ∧ W ∈ 𝓝 (1 : G) ∧
      ∀ y ∈ U, ∀ w ∈ W, y * w ∈ i.val := by
    obtain ⟨x, hx⟩ := (ho _ i.property).2
    have h : (fun p : G × G ↦ p.1 * p.2) ⁻¹' i.val ∈ 𝓝 (x,1) :=
      (continuous_fst.mul continuous_snd).continuousAt.preimage_mem_nhds
        (by simpa using (ho _ i.property).1.mem_nhds hx)
    rw [nhds_prod_eq] at h
    obtain ⟨U, hu, W, hw, hs⟩ := mem_prod_iff.mp h
    exact ⟨interior U, W, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hu⟩, hw,
      fun y hy w hw' ↦ hs (show (y,w) ∈ U ×ˢ W from ⟨interior_subset hy,hw'⟩)⟩
  choose U W hu hn hw hs using shrink
  choose A hc using fun i ↦ pre (U i) (hu i) (hn i)
  have hdis : Pairwise fun i j : S ↦ Disjoint i.val j.val :=
    fun i j h ↦ hd i.property j.property (fun e ↦ h (Subtype.ext e))
  let L (k : ℕ) := {i : S | (A i).card = k}
  have hl (k) : (L k).Finite := by
    by_contra h
    obtain ⟨t, ht, he⟩ := Set.Infinite.exists_subset_card_eq h (k+1)
    have hb := layer_bound pre Subtype.val U W hdis hw hs A hc t k (fun _ h ↦ ht h)
    exact (Nat.lt_irrefl k) (he ▸ hb : k+1 ≤ k)
  exact countable_coe_iff.mp (countable_univ_iff.mp
    ((countable_iUnion fun k ↦ (hl k).countable).mono fun i _ ↦ mem_iUnion.mpr ⟨_, rfl⟩))

/-- Every pseudocompact group has countable cellularity. -/
theorem pseudoCCC [PseudocompactSpace G] (S : Set (Set G))
    (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable :=
  ccc_of_finite_covers finite_cover S ho hd

/-- Every σ-compact space admitting a topological group structure has countable cellularity. -/
theorem ccc_of_sigmaCompact {X : Type*} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [SigmaCompactSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  obtain ⟨_, _⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  exact sigmaCCC

/-- Every pseudocompact space admitting a topological group structure has countable cellularity. -/
theorem ccc_of_pseudocompact {X : Type*} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [PseudocompactSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  obtain ⟨_, _⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  exact pseudoCCC

end TopologyByExample.GroupCellularity
