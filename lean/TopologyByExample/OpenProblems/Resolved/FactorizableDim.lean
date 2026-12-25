/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# Zero-dimensional factorizable paratopological groups are strongly zero-dimensional

Let `G` be a paratopological group with a base of clopen sets such that every continuous real
function on `G` factors through a continuous homomorphism onto a second countable paratopological
group. Call a coarser second countable topology on `G` *good* if multiplication is continuous for
it. Countably many good topologies generate a good topology, and every continuous real function is
continuous for a good topology.

So every good topology is contained in a good topology for which every neighbourhood of the identity
contains an open set that contains the identity and is clopen in `G`: iterate countably often the
addition of characteristic functions of clopen sets. By the Lindelöf property a finite cover by
sets that are open for this topology has a disjoint refinement that consists of clopen sets of `G`.

This proves TBE-OP-3939, Open Problem 8.8.3 of *Topological Groups and Related Structures* by
Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace Filter
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.FactorizableDim

variable {G : Type} [Group G]

/-- A coarser second countable topology with a continuous multiplication. -/
private structure Good (τ σ : TopologicalSpace G) : Prop where
  le : τ ≤ σ
  sc : @SecondCountableTopology G σ
  cm : @ContinuousMul G σ _

/-- The type of the good topologies. -/
private def GoodTop (τ : TopologicalSpace G) : Type := {σ : TopologicalSpace G // Good τ σ}

private theorem Good.iInf {τ : TopologicalSpace G} {ι : Type*} [Countable ι]
    {σ : ι → TopologicalSpace G} (h : ∀ i, Good τ (σ i)) : Good τ (⨅ i, σ i) where
  le := le_iInf fun i ↦ (h i).le
  sc := secondCountableTopology_iInf fun i ↦ (h i).sc
  cm := continuousMul_iInf fun i ↦ (h i).cm

variable [τ : TopologicalSpace G]

private theorem exists_good (hG : IsRThreeFactorizableParatop G) {f : G → ℝ} (hf : Continuous f) :
    ∃ σ : GoodTop τ, @Continuous G ℝ σ.val _ f := by
  obtain ⟨H, _, _, π, g, hH, -, -, h2, hπ, -, hg, hfg⟩ := hG f hf
  have : ContinuousMul H := ⟨hH⟩
  refine ⟨⟨.induced π inferInstance, ⟨hπ.le_induced, secondCountableTopology_induced _ _ _,
    continuousMul_induced π⟩⟩, ?_⟩
  have : f = g ∘ π := funext hfg
  rw [this]
  exact @Continuous.comp _ _ _ (.induced π inferInstance) _ _ _ _ hg continuous_induced_dom

private theorem exists_good_isOpen (hG : IsRThreeFactorizableParatop G) {C : Set G}
    (hC : IsClopen C) : ∃ σ : GoodTop τ, IsOpen[σ.val] C := by
  classical
  obtain ⟨σ, h2⟩ := exists_good hG (f := fun x ↦ if x ∈ C then (1 : ℝ) else 0)
    (continuous_if (by simp [hC.frontier_eq]) continuous_const.continuousOn
      continuous_const.continuousOn)
  refine ⟨σ, ?_⟩
  convert! @IsOpen.preimage _ _ σ.val _ _ h2 _ (isOpen_ne (x := (0 : ℝ)))
  ext x
  simp

private theorem exists_refine (hG : IsRThreeFactorizableParatop G) (hd : SmallInductiveDimLe 0 G)
    (σ : GoodTop τ) : ∃ σ' : GoodTop τ, σ'.val ≤ σ.val ∧
      ∀ W, IsOpen[σ.val] W → 1 ∈ W → ∃ C, IsOpen[σ'.val] C ∧ IsClopen C ∧ 1 ∈ C ∧ C ⊆ W := by
  obtain ⟨B, hBc, -, hB⟩ := @exists_countable_basis G σ.val σ.property.sc
  have hBc' : Countable {b // b ∈ B ∧ 1 ∈ b} := (hBc.mono (sep_subset B fun b ↦ 1 ∈ b)).to_subtype
  have h (b : {b // b ∈ B ∧ 1 ∈ b}) : ∃ C, IsClopen C ∧ 1 ∈ C ∧ C ⊆ b.val := by
    obtain ⟨V, h1, h2, h3, h4⟩ := hd 1 b.val
      (σ.property.le _ (@IsTopologicalBasis.isOpen _ σ.val _ _ hB b.property.1)) b.property.2
    exact ⟨V, isClopen_iff_frontier_eq_empty.2 h4, h2, h3⟩
  choose C hC hC1 hCb using h
  choose s hsC using fun b ↦ exists_good_isOpen hG (hC b)
  let t : Option {b // b ∈ B ∧ 1 ∈ b} → GoodTop τ := fun o ↦ o.elim σ s
  refine ⟨⟨⨅ o, (t o).val, .iInf fun o ↦ (t o).property⟩, iInf_le (fun o ↦ (t o).val) none,
    fun W hW h1 ↦ ?_⟩
  obtain ⟨b, hb, h1b, hbW⟩ := @IsTopologicalBasis.exists_subset_of_mem_open _ σ.val _ hB _ _ h1 hW
  exact ⟨C ⟨b, hb, h1b⟩, iInf_le (fun o ↦ (t o).val) (some ⟨b, hb, h1b⟩) _ (hsC _), hC _, hC1 _,
    (hCb _).trans hbW⟩

private theorem exists_closed_good (hG : IsRThreeFactorizableParatop G)
    (hd : SmallInductiveDimLe 0 G) (σ : GoodTop τ) : ∃ σ' : GoodTop τ, σ'.val ≤ σ.val ∧
      ∀ W, IsOpen[σ'.val] W → 1 ∈ W → ∃ C, IsOpen[σ'.val] C ∧ IsClopen C ∧ 1 ∈ C ∧ C ⊆ W := by
  choose next h2 h3 using exists_refine hG hd
  let S : ℕ → GoodTop τ := fun n ↦ n.rec σ fun _ s ↦ next s
  have hanti : Antitone fun n ↦ (S n).val := antitone_nat_of_succ_le fun n ↦ h2 (S n)
  refine ⟨⟨⨅ n, (S n).val, .iInf fun n ↦ (S n).property⟩, iInf_le (fun n ↦ (S n).val) 0,
    fun W hW hW1 ↦ ?_⟩
  have hW' : W ∈ @nhds G (⨅ n, (S n).val) 1 := (@mem_nhds_iff _ (⨅ n, (S n).val) _ _).2 ⟨W,
    Subset.rfl, hW, hW1⟩
  rw [nhds_iInf, mem_iInf_of_directed
    (directed_of_isDirected_le fun m n h ↦ nhds_mono (hanti h))] at hW'
  obtain ⟨n, hn⟩ := hW'
  obtain ⟨V, hVW, hV, hV1⟩ := (@mem_nhds_iff _ (S n).val _ _).1 hn
  obtain ⟨C, h4, h5, h6, h7⟩ := h3 (S n) V hV hV1
  exact ⟨C, iInf_le (fun n ↦ (S n).val) (n + 1) _ h4, h5, h6, h7.trans hVW⟩

private theorem exists_disjoint_refinement (σ : GoodTop τ)
    (h : ∀ x U, IsOpen[σ.val] U → x ∈ U → ∃ C, IsOpen[σ.val] C ∧ IsClopen C ∧ x ∈ C ∧ C ⊆ U)
    {k : ℕ} (U : Fin k → Set G) (hU : ∀ i, IsOpen[σ.val] (U i)) (hcov : ⋃ i, U i = univ) :
    ∃ V : Fin k → Set G, (∀ i, IsClopen (V i) ∧ V i ⊆ U i) ∧ ⋃ i, V i = univ := by
  have h' (x : G) : ∃ (i : Fin k) (C : Set G), IsOpen[σ.val] C ∧ IsClopen C ∧ x ∈ C ∧ C ⊆ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov ▸ mem_univ x)
    exact ⟨i, h x _ (hU i) hi⟩
  choose i C h1 h2 h3 h4 using h'
  obtain ⟨T, hT, hTC⟩ := @isOpen_iUnion_countable G σ.val σ.property.sc _ C h1
  have hT' : T.Nonempty := by
    obtain ⟨t, ht, -⟩ := mem_iUnion₂.1 (hTC ▸ mem_iUnion.2 ⟨1, h3 1⟩)
    exact ⟨t, ht⟩
  obtain ⟨e, rfl⟩ := hT.exists_eq_range hT'
  have hex (x : G) : ∃ n, x ∈ C (e n) := by
    obtain ⟨t, ⟨n, rfl⟩, h⟩ := mem_iUnion₂.1 (hTC ▸ mem_iUnion.2 ⟨x, h3 x⟩)
    exact ⟨n, h⟩
  classical
  have hloc (j : Fin k) : IsOpen {x | i (e (Nat.find (hex x))) = j} := by
    refine isOpen_iff_forall_mem_open.2 fun x hx ↦
      ⟨C (e (Nat.find (hex x))) ∩ ⋂ m ∈ Finset.range (Nat.find (hex x)), (C (e m))ᶜ, ?_,
        (h2 _).isOpen.inter (isOpen_biInter_finset fun m _ ↦ (h2 _).compl.isOpen),
        Nat.find_spec (hex x), mem_iInter₂.2 fun m hm ↦ Nat.find_min _ (Finset.mem_range.1 hm)⟩
    rintro y ⟨hy, hy'⟩
    have : Nat.find (hex y) = Nat.find (hex x) := (Nat.find_eq_iff _).2
      ⟨hy, fun m hm ↦ mem_iInter₂.1 hy' m (Finset.mem_range.2 hm)⟩
    simpa [this] using hx
  refine ⟨fun j ↦ {x | i (e (Nat.find (hex x))) = j}, fun j ↦ ⟨⟨⟨?_⟩, hloc j⟩, ?_⟩, ?_⟩
  · have : {x | i (e (Nat.find (hex x))) = j}ᶜ =
        ⋃ l : {l // l ≠ j}, {x | i (e (Nat.find (hex x))) = l} := by
      ext x
      simp
    rw [this]
    exact isOpen_iUnion fun l ↦ hloc l
  · rintro x rfl
    exact h4 _ (Nat.find_spec (hex x))
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨_, rfl⟩

/-- TBE-OP-3939: a zero-dimensional factorizable Tychonoff paratopological group is strongly
zero-dimensional. -/
public theorem op3939 : ZeroDimRFactorizableParatopologicalGroupStronglyZeroDim := by
  intro G _ _ hmul _ hG hd k f hf
  have : ContinuousMul G := ⟨hmul⟩
  choose s hsf using fun j ↦ exists_good hG (f j).continuous
  obtain ⟨σ, hle, hbase⟩ := exists_closed_good hG hd ⟨⨅ j, (s j).val, .iInf fun j ↦ (s j).property⟩
  have hfσ (j) : IsOpen[σ.val] {x | f j x ≠ 0} := hle _ (iInf_le (fun j ↦ (s j).val) j _
    (@IsOpen.preimage _ _ (s j).val _ _ (hsf j) _ (isOpen_ne (x := (0 : ℝ)))))
  have hmulσ (a : G) : @Continuous G G σ.val σ.val (a * ·) := by
    have := σ.property.cm
    exact @continuous_const_mul G σ.val _ inferInstance a
  obtain ⟨V, hV, hVcov⟩ := exists_disjoint_refinement σ (fun x U hU hx ↦ by
    obtain ⟨C, h1, h2, h3, h4⟩ := hbase ((x * ·) ⁻¹' U)
      (@IsOpen.preimage _ _ σ.val σ.val _ (hmulσ x) _ hU) (by simpa using hx)
    refine ⟨(x⁻¹ * ·) ⁻¹' C, @IsOpen.preimage _ _ σ.val σ.val _ (hmulσ _) _ h1,
      h2.preimage (continuous_const_mul _), by simpa using h3, fun y hy ↦ ?_⟩
    simpa using h4 hy) _ hfσ hf
  exact ⟨k, V, fun j ↦ ⟨(hV j).1, j, (hV j).2⟩, hVcov⟩

end TopologyByExample.OpenProblems.Resolved.FactorizableDim
