/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.Cantors
public import TopologyByExample.Theorems.CantorTree.Fresh
public import TopologyByExample.Theorems.CantorTree.Plan

/-!
# Choosing the common limit points, Baire witnesses and separating curves

At each stage we record one point for the colouring, one point for a dense $G_\delta$
Baire-category requirement in a basic open set, and one separating curve. The perfect pieces
around the core points are shared by all stages, so their saturations cost one fixed meagre set,
and every separating curve stays inside the fixed closed meagre obstacle `S.root`.

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section
open Set Topology Cardinal TopologicalSpace
namespace TopologyByExample.MetricZFC
open MillerPlane Conj5Carrier

/-- Stages indexed by the initial ordinal of the continuum. -/
abbrev Idx := (continuum.{0}).ord.ToType

private theorem small (i : Idx) : #(Iio i) < continuum := by
  have hc : #Idx = continuum := Cardinal.mk_ord_toType _
  simpa only [hc] using Cardinal.mk_Iio_lt i (by simp [Idx])

private theorem enumerate {Y : Type} [Nonempty Y] (h : #Y ≤ continuum) :
    ∃ f : Idx → Y, Function.Surjective f := by
  have hc : #Idx = continuum := Cardinal.mk_ord_toType _
  obtain ⟨e⟩ := h.trans_eq hc.symm
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

private theorem perfectSpace_carrier : PerfectSpace carrier := by
  constructor
  rw [preperfect_iff_nhds]
  intro x _ U hU
  by_contra h
  push Not at h
  have hsub : U ⊆ {x} := fun y hy ↦ h y ⟨hy, Set.mem_univ y⟩
  have hopen : IsOpen ({x} : Set carrier) := by
    rw [isOpen_singleton_iff_nhds_eq_pure]
    exact le_antisymm (Filter.le_pure_iff.mpr (Filter.mem_of_superset hU hsub)) (pure_le_nhds x)
  have huniv : ({x} : Set carrier) = Set.univ :=
    (isClopen_iff.mp ⟨isClosed_singleton, hopen⟩).resolve_left (singleton_nonempty x).ne_empty
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (show y ∈ ({x} : Set carrier) from huniv.symm ▸ Set.mem_univ y)

private theorem meagre_composants :
    IsMeagre {v : Bool → carrier | v false ∈ composant (v true)} := by
  let f := fun v : Bool → carrier ↦ (v true, v false)
  have hf : Continuous f := (continuous_apply true).prodMk (continuous_apply false)
  change IsMeagre (f ⁻¹' {p : carrier × carrier | p.2 ∈ composant p.1})
  rw [Conj5Cantor.composantRelation_eq_iUnion, preimage_iUnion]
  apply isMeagre_iUnion
  intro i
  have hc := (Conj5Cantor.isClosed_componentRelation
    (isOpen_of_mem_countableBasis i.property).isClosed_compl).preimage hf
  apply IsNowhereDense.isMeagre
  rw [isNowhereDense_iff_forall_notMem_nhds, hc.closure_eq]
  intro v _ hv
  have hm := indecomposable_carrier.isMeagre_composant (v true)
  obtain ⟨x, hxv, hx⟩ :=
    mem_closure_iff_nhds.mp (dense_of_mem_residual hm (v false)) _ (vary_fst hv)
  apply hx
  change (v true, x) ∈ {p : carrier × carrier | p.2 ∈ composant p.1}
  rw [Conj5Cantor.composantRelation_eq_iUnion]
  exact mem_iUnion.mpr ⟨i, hxv⟩

private structure BaireTask where
  U : countableBasis carrier
  W : ℕ → {V : Set carrier // IsOpen V ∧ Dense V}

private theorem nonempty_baireTask : Nonempty BaireTask := by
  obtain ⟨x⟩ := (inferInstance : Nonempty carrier)
  obtain ⟨U, hU, -, -⟩ := (isBasis_countableBasis carrier).exists_subset_of_mem_open
    (Set.mem_univ x) isOpen_univ
  exact ⟨⟨⟨U, hU⟩, fun _ ↦ ⟨Set.univ, isOpen_univ, dense_univ⟩⟩⟩

private theorem cardinal_baireTask : #BaireTask ≤ continuum := by
  let B := countableBasis carrier
  have hBc : #B ≤ ℵ₀ := mk_le_aleph0_iff.mpr (countable_countableBasis carrier).to_subtype
  have hopen : #{V : Set carrier // IsOpen V ∧ Dense V} ≤ continuum := by
    let φ : {V : Set carrier // IsOpen V ∧ Dense V} → Set B :=
      fun V ↦ {b : B | b.val ⊆ V.val}
    have hφ : Function.Injective φ := by
      intro V₁ V₂ h
      apply Subtype.ext
      ext x
      constructor
      · intro hx
        obtain ⟨b, hb, hxb, hbV⟩ :=
          (isBasis_countableBasis carrier).exists_subset_of_mem_open hx V₁.property.1
        have hb2 : (⟨b, hb⟩ : B) ∈ φ V₂ := h ▸ hbV
        exact hb2 hxb
      · intro hx
        obtain ⟨b, hb, hxb, hbV⟩ :=
          (isBasis_countableBasis carrier).exists_subset_of_mem_open hx V₂.property.1
        have hb1 : (⟨b, hb⟩ : B) ∈ φ V₁ := h.symm ▸ hbV
        exact hb1 hxb
    calc
      #{V : Set carrier // IsOpen V ∧ Dense V} ≤ #(Set B) := mk_le_of_injective hφ
      _ = 2 ^ #B := mk_set
      _ ≤ 2 ^ ℵ₀ := power_le_power_left (by norm_num) hBc
      _ = continuum := two_power_aleph0
  have hseq : #(ℕ → {V : Set carrier // IsOpen V ∧ Dense V}) ≤ continuum := by
    calc
      #(ℕ → {V : Set carrier // IsOpen V ∧ Dense V}) =
          #{V : Set carrier // IsOpen V ∧ Dense V} ^ #ℕ := mk_pi _ |>.trans (by simp)
      _ = #{V : Set carrier // IsOpen V ∧ Dense V} ^ ℵ₀ := by rw [mk_nat]
      _ ≤ continuum ^ ℵ₀ := power_le_power_right hopen
      _ = continuum := continuum_power_aleph0
  have hprod : #BaireTask ≤ #B * #(ℕ → {V : Set carrier // IsOpen V ∧ Dense V}) := by
    let ψ : BaireTask → B × (ℕ → {V : Set carrier // IsOpen V ∧ Dense V}) :=
      fun t ↦ (t.U, t.W)
    have hψ : Function.Injective ψ := fun t₁ t₂ h ↦ by
      cases t₁; cases t₂; simp only [ψ, Prod.mk.injEq] at h; rcases h with ⟨rfl, rfl⟩; rfl
    exact (mk_le_of_injective hψ).trans (by simp [mk_prod])
  calc
    #BaireTask ≤ ℵ₀ * continuum := hprod.trans (mul_le_mul' hBc hseq)
    _ = continuum := aleph0_mul_continuum

private theorem fresh_baire {ι : Type} (hi : #ι < continuum) (prev : ι → carrier)
    {A R : Set carrier} (hAm : IsMeagre A) (hRm : IsMeagre R) (t : BaireTask) :
    ∃ b : carrier, b ∈ t.U.val ∧ (∀ n, b ∈ (t.W n).val) ∧ b ∉ A ∧ b ∉ R ∧
      ∀ i, b ∉ composant (prev i) := by
  let : PerfectSpace carrier := perfectSpace_carrier
  have hWres : (⋂ n, (t.W n).val) ∈ _root_.residual carrier :=
    mem_residual.mpr ⟨⋂ n, (t.W n).val, Subset.rfl,
      IsGδ.iInter fun n ↦ (t.W n).property.1.isGδ,
      dense_iInter_of_isOpen_nat (fun n ↦ (t.W n).property.1) (fun n ↦ (t.W n).property.2)⟩
  have hG : ((⋂ n, (t.W n).val) ∩ Aᶜ ∩ Rᶜ) ∈ _root_.residual carrier :=
    Filter.inter_mem (Filter.inter_mem hWres hAm) hRm
  obtain ⟨f, hf, hf'⟩ := select_pairs
    (isOpen_of_mem_countableBasis t.U.property)
    (nonempty_of_mem_countableBasis t.U.property)
    hG meagre_composants
  let F := fun i : ι ↦ {z : ℕ → Bool | f z ∈ composant (prev i)}
  have hF (i : ι) : (F i).Countable := by
    apply Set.Subsingleton.countable
    intro x hx y hy
    exact by_contra fun hxy ↦ hf' x y hxy
      (indecomposable_carrier.mem_composant_trans (mem_composant_symm hy) hx)
  obtain ⟨z, -, hz⟩ := chooseOutside hi (Set.univ : Set (ℕ → Bool)) (by simp) F hF
  obtain ⟨hU, ⟨hW, hA⟩, hR⟩ := hf z
  exact ⟨f z, hU, mem_iInter.mp hW, hA, hR, fun i h ↦ hz i h⟩

variable (S : Scheme)

private structure Pair where
  r : carrier
  b : carrier
  J : LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' S.D.points)
  good : S.good J

variable {S} (Q : Prepared S.D S.root)

private structure Valid (c : Coloring S.D.points) (R : Set carrier) (t : BaireTask)
    {ι : Type} (old : ι → Pair S) (out : Pair S) : Prop where
  witness : ∃ C : CantorPiece S.D.points, C.points ⊆ insert out.r Q.points ∧
    Disjoint C.points c.deleted ∧ ColorWitness c C.points
  fresh : out.r ∈ S.D.points ∨
    (out.r ∉ Conj5Carrier.saturation Q.points ∧
      ∀ i, out.r ∉ composant (old i).r ∧ out.r ∉ composant (old i).b ∧
        out.r.val ∉ (old i).J.curve)
  b_mem : out.b ∈ t.U.val ∧ ∀ n, out.b ∈ (t.W n).val
  b_not_root : out.b ∉ S.root
  b_fresh : out.b ∉ Conj5Carrier.saturation Q.points ∧ out.b ∉ composant out.r ∧
    ∀ i, out.b ∉ composant (old i).r ∧ out.b ∉ composant (old i).b
  avoids : ∀ p ∈ insert out.r (range fun i ↦ (old i).r),
    p ∉ S.D.points → p.val ∉ out.J.curve
  color : (∀ p ∈ S.D.points, p.val ∈ out.J.curve → p ∈ R) ∨
    (∀ p ∈ S.D.points, p.val ∈ out.J.curve → p ∉ R)

private theorem nextPair (c : Coloring S.D.points) (R : Set carrier) (t : BaireTask)
    {ι : Type} (hi : #ι < continuum) (old : ι → Pair S) :
    ∃ out, Valid Q c R t old out := by
  let A := Conj5Carrier.saturation Q.points ∪ Conj5Carrier.saturation exceptionalSeed
  have hA : ComposantSaturated A := by
    intro p q hp hq
    exact hp.imp (fun h ↦ saturation_saturated _ h hq) (fun h ↦ saturation_saturated _ h hq)
  have hD : S.D.points ⊆ A := fun _ hx ↦ Or.inl (Conj5Carrier.subset_saturation _ (Q.sub hx))
  have hAm : IsMeagre A := Q.meagre.union (isMeagre_saturation_countable countable_exceptionalSeed)
  have hac : IsSigmaCompact A := by
    apply isSigmaCompact_of_isGδ_compl
    unfold A
    rw [compl_union]
    exact (isGδ_compl_of_isSigmaCompact Q.sigma).inter
      (isGδ_compl_of_isSigmaCompact (isSigmaCompact_saturation_countable countable_exceptionalSeed))
  have hi2 : #(ι ⊕ ι) < continuum := by
    rw [mk_sum, lift_id]
    exact add_lt_of_lt aleph0_le_continuum hi hi
  let oldPts : ι ⊕ ι → carrier := Sum.elim (fun i ↦ (old i).r) (fun i ↦ (old i).b)
  let oldJ : ι ⊕ ι → LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' S.D.points) :=
    Sum.elim (fun i ↦ (old i).J) (fun i ↦ (old i).J)
  have holdJ : ∀ k, S.good (oldJ k) := Sum.rec (fun i ↦ (old i).good) (fun i ↦ (old i).good)
  have hH := residual S hi2 hA hAm hac
    (fun _ hx ↦ Or.inr (Conj5Carrier.subset_saturation _ hx))
    hD oldPts oldJ holdJ c.finite
  obtain ⟨x, hx⟩ := c.red_nonempty
  obtain ⟨y, hy⟩ := c.blue_nonempty
  obtain ⟨r, hr, hred, hblue⟩ := isPreconnected_closed_iff.mp hH
    (closure c.red) (closure c.blue) isClosed_closure isClosed_closure
    (by rw [← closure_union, c.colors_union, (S.D.dense.sdiff_finite c.finite).closure_eq]
        exact subset_univ _)
    ⟨x, Or.inl (c.red_subset hx), subset_closure hx⟩
    ⟨y, Or.inl ⟨hy.1, fun h ↦ hy.2 (Or.inl h)⟩, subset_closure hy⟩
  have hdel : r ∉ c.deleted := by
    rcases hr with h | h
    · exact h.2
    · exact fun h' ↦ h.1 (hD (c.deleted_subset h'))
  have hq : r ∈ S.D.points ∨ r ∉ Conj5Carrier.saturation Q.points :=
    hr.imp And.left fun h he ↦ h.1 (Or.inl he)
  have hi3 : #(Option (ι ⊕ ι)) < continuum := by
    rw [mk_option]
    exact add_lt_of_lt aleph0_le_continuum hi2 (one_lt_aleph0.trans_le aleph0_le_continuum)
  let prevB : Option (ι ⊕ ι) → carrier := Option.elim' r oldPts
  obtain ⟨b, hbU, hbW, hbA, hbRoot, hbPrev⟩ := fresh_baire hi3 prevB hAm S.meagre_root t
  have hcard : #↥(insert r (range fun i ↦ (old i).r)) < continuum :=
    Cardinal.mk_insert_le.trans_lt (add_lt_of_lt aleph0_le_continuum
      (mk_range_le.trans_lt hi) (one_lt_aleph0.trans_le aleph0_le_continuum))
  obtain ⟨J, hg, ha, hj⟩ := S.chooseCurve R _ hcard
  refine ⟨⟨r, b, J, hg⟩, Q.witness c ⟨hred, hblue⟩ hdel hq,
    hr.imp And.left (fun h ↦ ⟨fun he ↦ h.1 (Or.inl he), fun i ↦
      ⟨(h.2 (Sum.inl i)).1, (h.2 (Sum.inr i)).1, (h.2 (Sum.inl i)).2⟩⟩),
    ⟨hbU, hbW⟩, hbRoot,
    ⟨fun he ↦ hbA (Or.inl he), hbPrev none, fun i ↦
      ⟨hbPrev (some (Sum.inl i)), hbPrev (some (Sum.inr i))⟩⟩, ha, hj⟩

private def seq (c : Idx → Coloring S.D.points) (R : Idx → S.D.Subsets) (T : Idx → BaireTask) :
    Idx → Pair S :=
  wellFounded_lt.fix (C := fun _ : Idx ↦ Pair S) fun i old ↦
    (nextPair Q (c i) (R i).val (T i) (small i) (fun j ↦ old j.val j.property)).choose

private theorem seq_valid (c : Idx → Coloring S.D.points) (R : Idx → S.D.Subsets)
    (T : Idx → BaireTask) (i : Idx) :
    Valid Q (c i) (R i).val (T i) (fun j : Iio i ↦ seq Q c R T j.val) (seq Q c R T i) := by
  rw [seq, WellFounded.fix_eq]
  exact (nextPair Q (c i) (R i).val (T i) (small i)
    (fun j ↦ seq Q c R T j.val)).choose_spec

private def points (c : Idx → Coloring S.D.points) (R : Idx → S.D.Subsets)
    (T : Idx → BaireTask) : Set carrier :=
  Q.points ∪ (range (fun i ↦ (seq Q c R T i).r) \ S.D.points) ∪
    range (fun i ↦ (seq Q c R T i).b)

private theorem independent (c : Idx → Coloring S.D.points) (R : Idx → S.D.Subsets)
    (T : Idx → BaireTask) : ComposantIndependent (points Q c R T) := by
  have hrb : ComposantIndependent
      ((range (fun i ↦ (seq Q c R T i).r) \ S.D.points) ∪ range (fun i ↦ (seq Q c R T i).b)) := by
    rintro x hx y hy hxy
    rcases hx with ⟨⟨i, rfl⟩, hi⟩ | ⟨i, rfl⟩ <;> rcases hy with ⟨⟨j, rfl⟩, hj⟩ | ⟨j, rfl⟩
    · rcases lt_trichotomy i j with h | rfl | h
      · exact False.elim (((((seq_valid Q c R T j).fresh.resolve_left hj).2 ⟨i, h⟩).1) hxy)
      · rfl
      · exact False.elim (((((seq_valid Q c R T i).fresh.resolve_left hi).2 ⟨j, h⟩).1)
          (mem_composant_symm hxy))
    · rcases lt_trichotomy i j with h | rfl | h
      · exact False.elim (((seq_valid Q c R T j).b_fresh.2.2 ⟨i, h⟩).1 hxy)
      · exact False.elim ((seq_valid Q c R T i).b_fresh.2.1 hxy)
      · exact False.elim (((((seq_valid Q c R T i).fresh.resolve_left hi).2 ⟨j, h⟩).2.1)
          (mem_composant_symm hxy))
    · rcases lt_trichotomy i j with h | rfl | h
      · exact False.elim (((((seq_valid Q c R T j).fresh.resolve_left hj).2 ⟨i, h⟩).2.1) hxy)
      · exact False.elim ((seq_valid Q c R T i).b_fresh.2.1 (mem_composant_symm hxy))
      · exact False.elim (((seq_valid Q c R T i).b_fresh.2.2 ⟨j, h⟩).1 (mem_composant_symm hxy))
    · rcases lt_trichotomy i j with h | rfl | h
      · exact False.elim (((seq_valid Q c R T j).b_fresh.2.2 ⟨i, h⟩).2 hxy)
      · rfl
      · exact False.elim (((seq_valid Q c R T i).b_fresh.2.2 ⟨j, h⟩).2 (mem_composant_symm hxy))
  have hdis : Disjoint
      ((range (fun i ↦ (seq Q c R T i).r) \ S.D.points) ∪ range (fun i ↦ (seq Q c R T i).b))
      (Conj5Carrier.saturation Q.points) := by
    rw [Set.disjoint_left]
    rintro _ (⟨⟨i, rfl⟩, hi⟩ | ⟨i, rfl⟩) h
    · exact ((seq_valid Q c R T i).fresh.resolve_left hi).1 h
    · exact (seq_valid Q c R T i).b_fresh.1 h
  rw [points, union_assoc]
  exact Q.independent.union_of_saturation hrb ((Set.disjoint_iff.mp hdis).trans (empty_subset _))

private theorem trace (c : Idx → Coloring S.D.points) (R : Idx → S.D.Subsets)
    (T : Idx → BaireTask) (i : Idx) {p : carrier} (hp : p ∈ points Q c R T)
    (hj : p.val ∈ (seq Q c R T i).J.curve) : p ∈ S.D.points := by
  rcases hp with (h | ⟨⟨j, rfl⟩, hn⟩) | ⟨j, rfl⟩
  · exact Q.avoids ⟨h, S.inside _ (seq Q c R T i).good _ hj⟩
  · rcases lt_trichotomy i j with h | rfl | h
    · exact False.elim ((((seq_valid Q c R T j).fresh.resolve_left hn).2 ⟨i, h⟩).2.2 hj)
    · exact False.elim ((seq_valid Q c R T i).avoids _ (mem_insert _ _) hn hj)
    · exact False.elim ((seq_valid Q c R T i).avoids _ (Or.inr ⟨⟨j, h⟩, rfl⟩) hn hj)
  · exact False.elim ((seq_valid Q c R T j).b_not_root
      (S.inside _ (seq Q c R T i).good _ hj))

private theorem common (c : Idx → Coloring S.D.points) (R : Idx → S.D.Subsets)
    (T : Idx → BaireTask) (hR : Function.Surjective R)
    {U V : Set carrier} (hu : U ⊆ points Q c R T) (hv : V ⊆ points Q c R T)
    (hU : IsPreconnected U) (hV : IsPreconnected V)
    (un : ¬U.Subsingleton) (vn : ¬V.Subsingleton) :
    (U ∩ V ∩ S.D.points).Nonempty := by
  have count (x : carrier) : (points Q c R T ∩ composant x).Countable := by
    apply Set.Subsingleton.countable
    intro a ha b hb
    exact independent Q c R T a ha.1 b hb.1
      (indecomposable_carrier.mem_composant_trans (mem_composant_symm ha.2) hb.2)
  obtain ⟨i, hi⟩ := hR ⟨U ∩ S.D.points, inter_subset_right⟩
  have sep := (seq Q c R T i).J.separating_carrier
  have hc := (seq_valid Q c R T i).color
  rw [hi] at hc
  rcases hc with hr | hb
  · obtain ⟨x, hx, hxv⟩ := sep.inter_nonempty hV
      (dense_of_countable_composant_intersections count hv hV vn)
    have hd := trace Q c R T i (hv hxv) hx
    exact ⟨x, ⟨(hr x hd hx).1, hxv⟩, hd⟩
  · obtain ⟨x, hx, hxu⟩ := sep.inter_nonempty hU
      (dense_of_countable_composant_intersections count hu hU un)
    have hd := trace Q c R T i (hu hxu) hx
    exact False.elim (hb x hd hx ⟨hxu, hd⟩)

private theorem baireSpace_points (c : Idx → Coloring S.D.points) (R : Idx → S.D.Subsets)
    (T : Idx → BaireTask) (hT : Function.Surjective T) :
    BaireSpace (points Q c R T) := by
  have hM_dense : Dense (points Q c R T) :=
    S.D.dense.mono fun _ hx ↦ Or.inl (Or.inl (Q.sub hx))
  refine ⟨fun f hof hdf ↦ dense_iff_inter_open.mpr fun O hO hOne ↦ ?_⟩
  have hW_ex (n : ℕ) : ∃ V : Set carrier, IsOpen V ∧ Dense V ∧ Subtype.val ⁻¹' V = f n := by
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp (hof n)
    refine ⟨V, hVo, dense_iff_inter_open.mpr fun U hUo hUne ↦ ?_, hVeq⟩
    obtain ⟨x, hxU, hxM⟩ := hM_dense.inter_open_nonempty U hUo hUne
    obtain ⟨y, hyU, hyf⟩ := (hdf n).inter_open_nonempty (Subtype.val ⁻¹' U)
      (hUo.preimage continuous_subtypeVal) ⟨⟨x, hxM⟩, hxU⟩
    rw [← hVeq] at hyf
    exact ⟨y.val, hyU, hyf⟩
  choose W hWo hWd hWeq using hW_ex
  obtain ⟨O', hO'o, hO'eq⟩ := isOpen_induced_iff.mp hO
  obtain ⟨x, hxO⟩ := hOne
  have hxO' : x.val ∈ O' := by rwa [← hO'eq] at hxO
  obtain ⟨U, hUb, -, hUO'⟩ := (isBasis_countableBasis carrier).exists_subset_of_mem_open hxO' hO'o
  obtain ⟨i, hi⟩ := hT ⟨⟨U, hUb⟩, fun n ↦ ⟨W n, hWo n, hWd n⟩⟩
  have hbM : (seq Q c R T i).b ∈ points Q c R T := Or.inr ⟨i, rfl⟩
  have hbm := (seq_valid Q c R T i).b_mem
  rw [hi] at hbm
  refine ⟨⟨(seq Q c R T i).b, hbM⟩, ?_, ?_⟩
  · rw [← hO'eq]
    exact hUO' hbm.1
  · exact mem_iInter.mpr fun n ↦ by rw [← hWeq n]; exact hbm.2 n

/-- Simultaneously solve all punctured colourings, all core partitions, and all Baire
dense $G_\delta$ requirements. -/
theorem Scheme.exists_plan (S : Scheme) :
    ∃ p : Plan, ComposantIndependent p.points ∧ BaireSpace p.points := by
  obtain ⟨Q⟩ := nonempty_prepared S.D S.closed_root S.meagre_root
  have := nonempty_coloring S.D
  have : Nonempty S.D.Subsets := ⟨⟨∅, empty_subset _⟩⟩
  have := nonempty_baireTask
  obtain ⟨c, hc⟩ := enumerate (cardinal_coloring S.D)
  obtain ⟨R, hR⟩ := enumerate S.D.cardinal_subsets
  obtain ⟨T, hT⟩ := enumerate cardinal_baireTask
  let M := points Q c R T
  refine ⟨⟨S.D, M, fun _ h ↦ Or.inl (Or.inl (Q.sub h)), ?_, ?_⟩,
    independent Q c R T, baireSpace_points Q c R T hT⟩
  · intro t
    obtain ⟨i, rfl⟩ := hc t
    obtain ⟨C, hC, hd, hw⟩ := (seq_valid Q c R T i).witness
    refine ⟨C, hC.trans (insert_subset ?_ (subset_union_left.trans subset_union_left)), hd, hw⟩
    by_cases h : (seq Q c R T i).r ∈ S.D.points
    · exact Or.inl (Or.inl (Q.sub h))
    · exact Or.inl (Or.inr ⟨⟨i, rfl⟩, h⟩)
  · intro U V hU hV un vn
    have sub (A : Set M) : Subtype.val '' A ⊆ M := by
      rintro _ ⟨x, _, rfl⟩
      exact x.property
    have ns (A : Set M) (h : ¬A.Subsingleton) : ¬(Subtype.val '' A).Subsingleton :=
      fun hs ↦ h fun _ hx _ hy ↦ Subtype.ext (hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
    obtain ⟨_, ⟨⟨x, hx, rfl⟩, ⟨y, hy, he⟩⟩, hd⟩ :=
      common Q c R T hR (sub U) (sub V)
        (hU.image _ continuous_subtypeVal.continuousOn)
        (hV.image _ continuous_subtypeVal.continuousOn) (ns U un) (ns V vn)
    exact ⟨x, ⟨hx, Subtype.val_injective he ▸ hy⟩, hd⟩

end TopologyByExample.MetricZFC
