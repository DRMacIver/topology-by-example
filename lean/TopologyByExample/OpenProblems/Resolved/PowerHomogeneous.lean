/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SparseTwin024
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.DenseSets
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.OpenProblems.Resolved.ClopenSums
import TopologyByExample.Theorems.SparseTwin042

/-!
# Homogeneous countable powers

Let `Z` be a first countable zero-dimensional compactum without isolated points in which every
nonempty open set contains a clopen copy of `Z`. Then every nonempty clopen subset of `Z` is
homeomorphic to `Z`, and `Z` is homogeneous: for every point `p` there is a homeomorphism from the
one-point compactification of `ℕ × Z` onto `Z` which maps the point at infinity to `p`.

The countable power of a first countable zero-dimensional compactum with a dense set of isolated
points has this property as soon as it is infinite. The homogeneity of these powers is a special
case of a theorem of A. Dow and E. Pearl, *Homogeneity in powers of zero-dimensional first-countable
spaces*, Proc. Amer. Math. Soc. 125 (1997); the argument through clopen copies goes back to
D. B. Motorov, T. Terada and M. V. Matveev.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.PowerHomogeneous

section Pieces

variable {A X Y : Type} [TopologicalSpace A] [TopologicalSpace X] [TopologicalSpace Y]

/-- Countably many open embeddings with disjoint ranges form an open embedding of the sum. -/
theorem isOpenEmbedding_pieces {f : ℕ → A → X} (hf : ∀ n, IsOpenEmbedding (f n))
    (hd : ∀ m n a b, f m a = f n b → m = n) :
    IsOpenEmbedding (fun p : ℕ × A ↦ f p.1 p.2) := by
  refine .of_continuous_injective_isOpenMap ?_ ?_ ?_
  · exact continuous_prod_of_discrete_left.2 fun n ↦ (hf n).continuous
  · rintro ⟨m, a⟩ ⟨n, b⟩ h
    obtain rfl := hd m n a b h
    exact congrArg (Prod.mk m) ((hf m).injective h)
  · intro U hU
    have : (fun p : ℕ × A ↦ f p.1 p.2) '' U = ⋃ n, f n '' (Prod.mk n ⁻¹' U) := by
      ext x
      constructor
      · rintro ⟨⟨n, a⟩, h, rfl⟩
        exact mem_iUnion.2 ⟨n, a, h, rfl⟩
      · intro h
        obtain ⟨n, a, ha, rfl⟩ := mem_iUnion.1 h
        exact ⟨(n, a), ha, rfl⟩
    rw [this]
    exact isOpen_iUnion fun n ↦ (hf n).isOpenMap _ (hU.preimage (Continuous.prodMk_right n))

/-- An open embedding with closed range splits its codomain. -/
theorem exists_split {g : X → Y} (hg : IsOpenEmbedding g) (hc : IsClosed (range g)) :
    Nonempty (Y ≃ₜ X ⊕ ↥(range g)ᶜ) := by
  obtain ⟨e⟩ := ClopenSums.sumCompl ⟨hc, hg.isOpen_range⟩
  exact ⟨e.symm.trans (hg.isEmbedding.toHomeomorph.symm.sumCongr (Homeomorph.refl _))⟩

private theorem codRestrict {g : X → Y} (hg : IsOpenEmbedding g) {U : Set Y}
    (h : ∀ x, g x ∈ U) : IsOpenEmbedding (codRestrict g U h) := by
  refine .of_continuous_injective_isOpenMap (hg.continuous.codRestrict h)
    (hg.injective.codRestrict h) fun O hO ↦ ?_
  have : Set.codRestrict g U h '' O = Subtype.val ⁻¹' (g '' O) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x, hx, rfl⟩
    · rintro ⟨x, hx, hxy⟩
      exact ⟨x, hx, Subtype.ext hxy⟩
  rw [this]
  exact (hg.isOpenMap O hO).preimage continuous_subtypeVal

end Pieces

variable {Z : Type} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z] [FirstCountableTopology Z]
  [ZeroDimensionalSpace Z]

omit [CompactSpace Z] in
/-- Decreasing clopen neighbourhoods of a nonisolated point with nonempty differences. -/
private theorem exists_nbhds {p : Z} (hp : ¬ IsOpen {p}) : ∃ W : ℕ → Set Z, W 0 = univ ∧
    (∀ n, IsClopen (W n) ∧ p ∈ W n ∧ W (n + 1) ⊆ W n ∧ (W n \ W (n + 1)).Nonempty) ∧
      ∀ U ∈ 𝓝 p, ∃ n, W n ⊆ U := by
  obtain ⟨B, hB⟩ := (𝓝 p).exists_antitone_basis
  have hnext (n : ℕ) (W : {W : Set Z // IsClopen W ∧ p ∈ W}) :
      ∃ W' : {W : Set Z // IsClopen W ∧ p ∈ W}, W'.val ⊆ W.val ∧ W'.val ⊆ B n ∧
        (W.val \ W'.val).Nonempty := by
    obtain ⟨W, hW, hpW⟩ := W
    obtain ⟨x, hx, hxp⟩ : ∃ x ∈ W, x ≠ p := by
      by_contra! h
      exact hp (by
        convert hW.isOpen
        exact (subset_singleton_iff.2 h).antisymm (singleton_subset_iff.2 hpW) |>.symm)
    have hn : W ∩ B n ∩ {x}ᶜ ∈ 𝓝 p := inter_mem (inter_mem (hW.isOpen.mem_nhds hpW)
      (hB.toHasBasis.mem_of_mem trivial)) (isOpen_compl_singleton.mem_nhds hxp.symm)
    obtain ⟨V, hV, hpV, hVs⟩ := isTopologicalBasis_isClopen.mem_nhds_iff.1 hn
    exact ⟨⟨V, hV, hpV⟩, fun y hy ↦ (hVs hy).1.1, fun y hy ↦ (hVs hy).1.2, x, hx,
      fun h ↦ (hVs h).2 rfl⟩
  choose next h₁ h₂ h₃ using hnext
  let W : ℕ → {W : Set Z // IsClopen W ∧ p ∈ W} :=
    Nat.rec ⟨univ, isClopen_univ, mem_univ p⟩ next
  refine ⟨fun n ↦ (W n).val, rfl, fun n ↦ ⟨(W n).property.1, (W n).property.2, h₁ n (W n),
    h₃ n (W n)⟩, fun U hU ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hB.toHasBasis.mem_iff.1 hU
  exact ⟨n + 1, (h₂ n (W n)).trans hn⟩

omit [CompactSpace Z] in
/-- The complement of a point is divided into nonempty clopen sets which converge to it. -/
private theorem exists_pieces {p : Z} (hp : ¬ IsOpen {p}) : ∃ D : ℕ → Set Z,
    (∀ n, IsClopen (D n) ∧ (D n).Nonempty ∧ p ∉ D n) ∧ (∀ x ≠ p, ∃ n, x ∈ D n) ∧
      ∀ m n x, x ∈ D m → x ∈ D n → m = n := by
  obtain ⟨W, h0, hW, hU⟩ := exists_nbhds hp
  have hanti : Antitone W := antitone_nat_of_succ_le fun n ↦ (hW n).2.2.1
  refine ⟨fun n ↦ W n \ W (n + 1), fun n ↦ ⟨(hW n).1.diff (hW _).1, (hW n).2.2.2,
    fun h ↦ h.2 (hW _).2.1⟩, fun x hx ↦ ?_, fun m n x hm hn ↦ ?_⟩
  · have hex : ∃ n, x ∉ W n := by
      obtain ⟨n, hn⟩ := hU {x}ᶜ (isOpen_compl_singleton.mem_nhds hx.symm)
      exact ⟨n, fun h ↦ hn h rfl⟩
    classical
    have hpos : Nat.find hex ≠ 0 := fun h ↦ Nat.find_spec hex (h ▸ h0 ▸ mem_univ x)
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero hpos
    refine ⟨k, not_not.1 (Nat.find_min hex (by omega)), ?_⟩
    rw [← Nat.succ_eq_add_one, ← hk]
    exact Nat.find_spec hex
  · by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact hm.2 (hanti h hn.1)
    · exact hn.2 (hanti h hm.1)

variable (Z) in
/-- Every nonempty open set contains a clopen copy of the space, and no point is isolated. -/
structure SelfSimilar : Prop where
  /-- Copies of the space. -/
  copy : ∀ U : Set Z, IsOpen U → U.Nonempty → ∃ g : Z → Z, IsOpenEmbedding g ∧ range g ⊆ U
  /-- There are no isolated points. -/
  not_isolated : ∀ p : Z, ¬ IsOpen {p}

section Homogeneity

variable (h : SelfSimilar Z)

include h

/-- The space absorbs each of its clopen subsets. -/
private theorem absorb [Nonempty Z] {A : Type} [TopologicalSpace A] [CompactSpace A] {a : A → Z}
    (ha : IsOpenEmbedding a) : Nonempty (Z ⊕ A ≃ₜ Z) := by
  let p : Z := Classical.arbitrary Z
  have : T2Space A := ha.isEmbedding.t2Space
  obtain ⟨D, hD, hcov, hdisj⟩ := exists_pieces (h.not_isolated p)
  choose g hg hgD using fun n ↦ h.copy (D n) (hD n).1.isOpen (hD n).2.1
  have hmem (n : ℕ) (x : A) : g n (a x) ∈ D n := hgD n ⟨_, rfl⟩
  have hne (n : ℕ) (x : A) : g n (a x) ∈ ({p}ᶜ : Set Z) := fun hx ↦
    (hD n).2.2 ((mem_singleton_iff.1 hx) ▸ hmem n x)
  let f (n : ℕ) : A → ({p}ᶜ : Set Z) := Set.codRestrict (g n ∘ a) _ (hne n)
  have hf (n : ℕ) : IsOpenEmbedding (f n) := codRestrict ((hg n).comp ha) _
  have hF := isOpenEmbedding_pieces hf fun m n x y hxy ↦
    hdisj m n (g m (a x)) (hmem m x) (by
      have : g m (a x) = g n (a y) := congrArg Subtype.val hxy
      exact this ▸ hmem n y)
  have hc : IsClosed (range fun q : ℕ × A ↦ f q.1 q.2) := by
    refine ⟨isOpen_iff_mem_nhds.2 fun x hx ↦ ?_⟩
    obtain ⟨n, hn⟩ := hcov x.val x.property
    have hcl : IsClosed (range (f n)) := (isCompact_range (hf n).continuous).isClosed
    refine mem_of_superset (inter_mem (((hD n).1.isOpen.preimage continuous_subtypeVal).mem_nhds hn)
      (hcl.isOpen_compl.mem_nhds fun ⟨y, hy⟩ ↦ hx ⟨(n, y), hy⟩)) ?_
    rintro y ⟨hy, hy'⟩ ⟨⟨m, z⟩, rfl⟩
    obtain rfl := hdisj m n _ (hmem m z) hy
    exact hy' ⟨z, rfl⟩
  obtain ⟨e⟩ := exists_split hF hc
  let shift : ((ℕ × A) ⊕ A) ≃ₜ ℕ × A :=
    ((Homeomorph.refl _).sumCongr (Homeomorph.punitProd A).symm).trans
      (Homeomorph.sumProdDistrib.symm.trans
        ((Equiv.natEquivNatSumPUnit.{0}.symm.toHomeomorphOfDiscrete).prodCongr
          (Homeomorph.refl A)))
  let e₁ : (({p}ᶜ : Set Z) ⊕ A) ≃ₜ ({p}ᶜ : Set Z) :=
    (e.sumCongr (Homeomorph.refl A)).trans (((Homeomorph.sumAssoc _ _ _).trans
      (((Homeomorph.refl _).sumCongr (Homeomorph.sumComm _ _)).trans
        ((Homeomorph.sumAssoc _ _ _).symm.trans (shift.sumCongr (Homeomorph.refl _))))).trans
          e.symm)
  let e₂ : OnePoint ({p}ᶜ : Set Z) ≃ₜ Z := OnePoint.equivOfIsEmbeddingOfRangeEq p Subtype.val
    IsEmbedding.subtypeVal Subtype.range_coe
  let e₃ : OnePoint (({p}ᶜ : Set Z) ⊕ A) ≃ₜ Z ⊕ A :=
    OnePoint.equivOfIsEmbeddingOfRangeEq (Sum.inl p) (Sum.map Subtype.val id)
      (IsOpenEmbedding.of_continuous_injective_isOpenMap
        (continuous_subtypeVal.sumMap continuous_id)
        (Subtype.val_injective.sumMap injective_id)
        (isOpen_compl_singleton.isOpenMap_subtypeVal.sumMap IsOpenMap.id)).isEmbedding (by
        ext x
        rcases x with x | x <;> simp)
  exact ⟨e₃.symm.trans (e₁.onePointCongr.trans e₂)⟩

/-- Every nonempty clopen subset is homeomorphic to the whole space. -/
theorem homeomorph_clopen {U : Set Z} (hU : IsClopen U) (hne : U.Nonempty) :
    Nonempty (Z ≃ₜ U) := by
  have : Nonempty Z := hne.to_type
  obtain ⟨g, hg, hgU⟩ := h.copy U hU.isOpen hne
  have hg' : IsOpenEmbedding (Set.codRestrict g U fun x ↦ hgU ⟨x, rfl⟩) := codRestrict hg _
  have : CompactSpace U := isCompact_iff_compactSpace.1 hU.isClosed.isCompact
  have hc : IsClosed (range (Set.codRestrict g U fun x ↦ hgU ⟨x, rfl⟩)) :=
    (isCompact_range hg'.continuous).isClosed
  obtain ⟨e⟩ := exists_split hg' hc
  let A : Set U := (range (Set.codRestrict g U fun x ↦ hgU ⟨x, rfl⟩))ᶜ
  have : CompactSpace A := isCompact_iff_compactSpace.1 hg'.isOpen_range.isClosed_compl.isCompact
  obtain ⟨e'⟩ := absorb h (a := fun x : A ↦ x.val.val)
    (hU.isOpen.isOpenEmbedding_subtypeVal.comp hc.isOpen_compl.isOpenEmbedding_subtypeVal)
  exact ⟨e'.symm.trans e.symm⟩

/-- The space is homogeneous. -/
theorem homogeneous : IsHomogeneousSpace Z := by
  have key (p : Z) : ∃ e : OnePoint (ℕ × Z) ≃ₜ Z, e OnePoint.infty = p := by
    obtain ⟨D, hD, hcov, hdisj⟩ := exists_pieces (h.not_isolated p)
    let e (n : ℕ) : Z ≃ₜ D n := (homeomorph_clopen h (hD n).1 (hD n).2.1).some
    have hf (n : ℕ) : IsOpenEmbedding (fun x ↦ (e n x).val) :=
      (hD n).1.isOpen.isOpenEmbedding_subtypeVal.comp (e n).isOpenEmbedding
    have hF := isOpenEmbedding_pieces hf fun m n x y hxy ↦
      hdisj m n (e m x) (e m x).property (hxy ▸ (e n y).property)
    have hr : (range fun q : ℕ × Z ↦ (e q.1 q.2).val) = {p}ᶜ := by
      ext x
      constructor
      · rintro ⟨⟨n, y⟩, rfl⟩ hx
        exact (hD n).2.2 ((mem_singleton_iff.1 hx) ▸ (e n y).property)
      · intro hx
        obtain ⟨n, hn⟩ := hcov x hx
        exact ⟨(n, (e n).symm ⟨x, hn⟩), by simp⟩
    exact ⟨OnePoint.equivOfIsEmbeddingOfRangeEq p _ hF.isEmbedding hr, rfl⟩
  intro x y
  obtain ⟨e, rfl⟩ := key x
  obtain ⟨e', rfl⟩ := key y
  exact ⟨e.symm.trans e', by simp⟩

end Homogeneity

/-- The countable power of a compactum with a dense set of isolated points contains clopen copies
of itself in all nonempty open sets. -/
theorem selfSimilar_power {S : Type} [TopologicalSpace S] [Nontrivial S]
    (hd : DenseIsolatedPoints S) : SelfSimilar (ℕ → S) := by
  classical
  have hcopy : ∀ U : Set (ℕ → S), IsOpen U → U.Nonempty →
      ∃ g : (ℕ → S) → ℕ → S, IsOpenEmbedding g ∧ range g ⊆ U := by
    rintro U hU ⟨x, hx⟩
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU x hx
    have hex (i : ℕ) : ∃ e : S, IsOpen {e} ∧ (i ∈ I → e ∈ u i) := by
      by_cases hi : i ∈ I
      · obtain ⟨e, he, ho⟩ := DenseIsolatedPoints.iff.1 hd (u i) (hu i hi).1 ⟨_, (hu i hi).2⟩
        exact ⟨e, ho, fun _ ↦ he⟩
      · obtain ⟨e, -, ho⟩ := DenseIsolatedPoints.iff.1 hd univ isOpen_univ ⟨x i, trivial⟩
        exact ⟨e, ho, fun h ↦ absurd h hi⟩
    choose e he heu using hex
    let n := I.sup id + 1
    have hn {i : ℕ} (hi : i ∈ I) : i < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
    let g (y : ℕ → S) (i : ℕ) : S := if i < n then e i else y (i - n)
    have hg : Continuous g := continuous_pi fun i ↦ by
      by_cases hi : i < n
      · simpa only [g, hi, ↓reduceIte] using continuous_const
      · simpa only [g, hi, ↓reduceIte] using continuous_apply (i - n)
    have hr : range g = ⋂ i ∈ Finset.range n, (fun z : ℕ → S ↦ z i) ⁻¹' {e i} := by
      ext z
      simp only [mem_iInter, Finset.mem_range, mem_preimage, mem_singleton_iff]
      constructor
      · rintro ⟨y, rfl⟩ i hi
        exact ite_eq_left hi
      · intro h
        refine ⟨fun k ↦ z (k + n), funext fun i ↦ ?_⟩
        by_cases hi : i < n
        · simp only [g, hi, ↓reduceIte, h i hi]
        · simp only [g, hi, ↓reduceIte, Nat.sub_add_cancel (not_lt.1 hi)]
    refine ⟨g, ⟨Function.LeftInverse.isEmbedding (g := g) (f := fun z k ↦ z (k + n)) ?_
      (continuous_pi fun k ↦ continuous_apply _) hg, ?_⟩, ?_⟩
    · intro y
      funext k
      simp [g]
    · rw [hr]
      exact isOpen_biInter_finset fun i _ ↦ (he i).preimage (continuous_apply i)
    · rintro _ ⟨y, rfl⟩
      refine hsub fun i hi ↦ ?_
      simp only [g, hn hi, ↓reduceIte]
      exact heu i hi
  refine ⟨hcopy, fun p hp ↦ ?_⟩
  obtain ⟨g, hg, hgp⟩ := hcopy {p} hp ⟨p, rfl⟩
  obtain ⟨a, b, hab⟩ := exists_pair_ne (ℕ → S)
  exact hab (hg.injective ((hgp ⟨a, rfl⟩).trans (hgp ⟨b, rfl⟩).symm))

/-- The countable power of a first countable zero-dimensional compactum with a dense set of isolated
points is homogeneous. -/
theorem homogeneous_power {S : Type} [TopologicalSpace S] [CompactSpace S] [T2Space S]
    [FirstCountableTopology S] [ZeroDimensionalSpace S] [Nontrivial S]
    (hd : DenseIsolatedPoints S) : IsHomogeneousSpace (ℕ → S) := by
  have : ZeroDimensionalSpace (ℕ → S) := Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  exact homogeneous (selfSimilar_power hd)

end TopologyByExample.OpenProblems.Resolved.PowerHomogeneous
