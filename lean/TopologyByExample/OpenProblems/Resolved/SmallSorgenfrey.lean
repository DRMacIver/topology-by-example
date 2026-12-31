/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.StrongQSets
public import TopologyByExample.Spaces.SorgenfreyPlane
import all TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos

/-!
# Powers of small subspaces of the Sorgenfrey line

Under Martin's axiom for σ-centred orders and the failure of CH, the countable power of
every subspace of the Sorgenfrey line of size at most ℵ₁ is perfectly normal. We group
lower corners of boxes by simultaneously controlling the closures of their coordinate
projections after countably many rational cuts. A symmetric example gives the positive
consistency directions of TBE-OP-2982 and TBE-OP-2983.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.SmallSorgenfrey

open Set Filter Topology TopologicalSpace Cardinal SetTheory SuslinLine PearlTopologyProceedings2
open scoped TopologyByExample.SorgenfreyLine

variable (hMA : MartinsAxiomSigmaCentredFull) (hCH : continuum.{0} ≠ ℵ₁)

section Grouping

include hMA hCH

/-- A countable family of pointwise upper bounds covers a small family of functions. -/
private theorem bounds {X : Type} (hX : #X ≤ ℵ₁) (f : X → ℕ → ℕ) :
    ∃ g : ℕ → ℕ → ℕ, ∀ x, ∃ n, ∀ k, f x k ≤ g n k := by
  have hb : CardinalCharacteristics.boundingNumber = 𝔠 :=
    CardinalCharacteristics.boundingNumber_eq_continuum_of_p_eq_c
      (pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred hMA)
  have h : CardinalCharacteristics.IsEventuallyBounded (range f) := by
    by_contra hu
    have hn := CardinalCharacteristics.IsUnbounded.boundingNumber_le hu
    rw [hb] at hn
    exact hCH ((hn.trans (mk_range_le.trans hX)).antisymm aleph_one_le_continuum)
  obtain ⟨g, hg⟩ := h
  refine ⟨fun n k ↦ max n (g k), fun x ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg (f x) (mem_range_self x))
  obtain ⟨n, hn⟩ := ((finite_Iio N).image (f x)).bddAbove
  refine ⟨n, fun k ↦ ?_⟩
  rcases lt_or_ge k N with hk | hk
  · exact le_max_of_le_left (hn (mem_image_of_mem _ hk))
  · exact le_max_of_le_right (hN k hk)

/-- For a map to an ordinary Euclidean space, any subfamily has image relatively Fσ. -/
private theorem closedPieces {X Y : Type} [MetricSpace Y] [SecondCountableTopology Y]
    (hX : #X ≤ ℵ₁) (f : X → Y) (A : Set X) :
    ∃ C : ℕ → Set Y, (∀ k, IsClosed (C k)) ∧ ∀ x, f x ∈ f '' A ↔ ∃ k, f x ∈ C k := by
  let D : Set (range f) := Subtype.val ⁻¹' (f '' A)
  have hD : IsGδ Dᶜ := by
    rcases (mk_range_le (f := f) |>.trans hX).lt_or_eq with hl | he
    · have : Countable (range f) := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp hl)
      have hd : Dᶜ = ⋂ x : D, ({x.val} : Set (range f))ᶜ := by
        ext x
        simp only [mem_compl_iff, mem_iInter, mem_singleton_iff]
        exact ⟨fun hx t ht ↦ hx (ht.symm ▸ t.property), fun h hx ↦ h ⟨x, hx⟩ rfl⟩
      exact hd.symm ▸ IsGδ.iInter_of_isOpen fun _ ↦ isClosed_singleton.isOpen_compl
    · exact (StrongQSets.of_size hMA hCH he).2.2.2 _
  obtain ⟨U, ho, he⟩ := hD.eq_iInter_nat
  choose C hC hU using fun k ↦
    isClosed_induced_iff.mp (show IsClosed (U k)ᶜ from (ho k).isClosed_compl)
  refine ⟨C, hC, fun x ↦ ?_⟩
  let z : range f := ⟨f x, mem_range_self x⟩
  change z ∈ D ↔ ∃ k, z ∈ Subtype.val ⁻¹' C k
  simp only [hU, mem_compl_iff]
  have he' := Set.ext_iff.mp he z
  simp only [mem_compl_iff, mem_iInter] at he'
  exact not_iff_not.mp (by simpa using he')

/-- A simultaneous decomposition for all the coordinate tests used below. -/
private theorem groups {X Y T : Type} [MetricSpace Y] [SecondCountableTopology Y]
    [Countable T] [Nonempty T] (hX : #X ≤ ℵ₁) (f : T → X → Y)
    (D : T → Set X) (A : Set X) :
    ∃ M : ℕ → Set X, A ⊆ ⋃ n, M n ∧ (∀ n, M n ⊆ A) ∧
      ∀ n t b, f t b ∈ closure (f t '' (M n ∩ D t)) → f t b ∈ f t '' (A ∩ D t) := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat T
  choose C hC hiff using fun k ↦ closedPieces hMA hCH hX (f (e k)) (A ∩ D (e k))
  have ex : ∀ x : X, ∀ k, ∃ j, x ∈ A ∩ D (e k) → f (e k) x ∈ C k j := by
    intro x k
    by_cases hx : x ∈ A ∩ D (e k)
    · obtain ⟨j, hj⟩ := (hiff k x).mp (mem_image_of_mem _ hx)
      exact ⟨j, fun _ ↦ hj⟩
    · exact ⟨0, fun h ↦ (hx h).elim⟩
  choose j hj using ex
  obtain ⟨g, hg⟩ := bounds hMA hCH hX j
  refine ⟨fun n ↦ {x ∈ A | ∀ k, j x k ≤ g n k}, fun x hx ↦ ?_, fun _ _ hx ↦ hx.1, ?_⟩
  · obtain ⟨n, hn⟩ := hg x
    exact mem_iUnion.mpr ⟨n, hx, hn⟩
  rintro n t b hb
  obtain ⟨k, rfl⟩ := he t
  have hc : IsClosed (⋃ i ∈ Iic (g n k), C k i) :=
    (finite_Iic _).isClosed_biUnion fun i _ ↦ hC k i
  apply (hiff k b).mpr
  have hm : f (e k) b ∈ ⋃ i ∈ Iic (g n k), C k i := by
    refine closure_minimal ?_ hc hb
    rintro _ ⟨x, ⟨⟨hx, hbound⟩, hD⟩, rfl⟩
    exact mem_iUnion₂.mpr ⟨j x k, hbound k, hj x k ⟨hx, hD⟩⟩
  obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hm
  exact ⟨i, hi⟩

end Grouping

section Tests

open SorgenfreyLine

private noncomputable def project : Option ℚ → ℝₗ → ℝ
  | none => toReal
  | some _ => fun _ ↦ 0

private def cut : Option ℚ → ℝₗ → Prop
  | none => fun _ ↦ True
  | some r => fun x ↦ x < (r : ℝₗ)

private def tight : Option ℚ → ℝₗ → Prop
  | none => fun _ ↦ True
  | some r => fun x ↦ (r : ℝₗ) < x

private theorem below {r : Option ℚ} {a b : ℝₗ} (ha : cut r a)
    (hb : tight r b) (he : project r a = project r b) : a ≤ b := by
  cases r with
  | none => exact (toReal.injective he).le
  | some _ => exact (lt_trans ha hb).le

/-- Either a coordinate of the lower corner tends to the limit coordinate in the ordinary
topology or we can impose a rational upper bound strictly below the limit. -/
private theorem oneTest {X : Type} {l : Ultrafilter X} {a z : X → ℝₗ} {b : ℝₗ}
    (hz : Tendsto z l (𝓝 b)) (ha : ∀ᶠ x in l, a x ≤ z x) :
    ∃ r, tight r b ∧ (∀ᶠ x in l, cut r (a x)) ∧
      Tendsto (fun x ↦ project r (a x)) l (𝓝 (project r b)) := by
  by_cases h : ∃ r : ℚ, (r : ℝₗ) < b ∧ ∀ᶠ x in l, a x < (r : ℝₗ)
  · obtain ⟨r, hr, hlt⟩ := h
    exact ⟨some r, hr, hlt, tendsto_const_nhds⟩
  refine ⟨none, trivial, Eventually.of_forall fun _ ↦ trivial, ?_⟩
  change Tendsto (fun x ↦ toReal (a x)) l (𝓝 (toReal b))
  refine tendsto_order.mpr ⟨fun c hc ↦ ?_, fun c hc ↦ ?_⟩
  · obtain ⟨q, hq, hqb⟩ := exists_rat_btwn
      (show toReal.symm c < b from toReal_lt_toReal.mp (by simpa using hc))
    have hge : ∀ᶠ x in l, ¬ a x < (q : ℝₗ) :=
      Ultrafilter.eventually_not.mpr fun hl ↦ h ⟨q, hqb, hl⟩
    filter_upwards [hge] with x hx
    simpa using (toReal_lt_toReal.mpr (hq.trans_le (le_of_not_gt hx)))
  · filter_upwards [ha, (continuous_toReal.continuousAt.tendsto.comp hz).eventually
      (gt_mem_nhds hc)] with x hx hx'
    exact (toReal_le_toReal.mpr hx).trans_lt hx'

variable {S : Set ℝₗ} {n : ℕ}

private def box (t : Fin n → ℚ) (a : Fin n → S) : Set (ℕ → S) :=
  {x | ∀ i : Fin n, (x i.val).val ∈ Ico (a i).val (t i : ℝₗ)}

private theorem box_open (t : Fin n → ℚ) (a : Fin n → S) : IsOpen (box t a) := by
  rw [box, ofPred_forall]
  exact isOpen_iInter_of_finite fun i ↦ (SorgenfreyLine.isOpen_Ico _ _).preimage
    (continuous_subtypeVal.comp (continuous_apply i.val))

private noncomputable def coord (q : Fin n → Option ℚ) (a : Fin n → S) : Fin n → ℝ :=
  fun i ↦ project (q i) (a i).val

private def domain (q : Fin n → Option ℚ) : Set (Fin n → S) :=
  {a | ∀ i, cut (q i) (a i).val}

/-- The union of boxes in a group has closure inside the original open set. -/
private theorem box_closure {U : Set (ℕ → S)} {t : Fin n → ℚ}
    {M A : Set (Fin n → S)} (hA : ∀ a ∈ A, box t a ⊆ U)
    (hM : ∀ q (b : Fin n → S), coord q b ∈ closure (coord q '' (M ∩ domain q)) →
      coord q b ∈ coord q '' (A ∩ domain q)) :
    closure (⋃ a ∈ M, box t a) ⊆ U := by
  classical
  intro b hb
  obtain ⟨l, hl, ht⟩ := mem_closure_iff_ultrafilter.mp hb
  have : Nonempty (Fin n → S) := ⟨fun i ↦ b i.val⟩
  choose! a hma hba using fun x (hx : x ∈ ⋃ a ∈ M, box t a) ↦ mem_iUnion₂.mp hx
  have he : ∀ᶠ x in l, a x ∈ M ∧ x ∈ box t (a x) :=
    Filter.mem_of_superset hl fun x hx ↦ ⟨hma x hx, hba x hx⟩
  have hp (i : Fin n) : Tendsto (fun x : ℕ → S ↦ (x i.val).val) l (𝓝 (b i.val).val) :=
    (continuous_subtypeVal.comp (continuous_apply i.val)).continuousAt.tendsto.mono_left ht
  choose q hq hd hc using fun i : Fin n ↦ oneTest (hp i)
    (he.mono fun x hx ↦ (hx.2 i).1)
  let b' : Fin n → S := fun i ↦ b i.val
  have htend : Tendsto (fun x ↦ coord q (a x)) l (𝓝 (coord q b')) :=
    tendsto_pi_nhds.mpr hc
  have hm : coord q b' ∈ closure (coord q '' (M ∩ domain q)) := by
    apply mem_closure_of_tendsto htend
    filter_upwards [he, eventually_all.mpr hd] with x hx hx'
    exact mem_image_of_mem _ ⟨hx.1, hx'⟩
  obtain ⟨y, ⟨hy, hd'⟩, hyb⟩ := hM q b' hm
  apply hA y hy
  intro i
  refine ⟨below (hd' i) (hq i) (congrFun hyb i), ?_⟩
  exact (isClopen_Iio (t i : ℝₗ)).isClosed.mem_of_tendsto (hp i)
    (he.mono fun _ hx ↦ (hx.2 i).2)

end Tests

variable {S : Set ℝₗ}

/-- A box with rational upper bounds around a given point of an open set. -/
private theorem exists_box {U : Set (ℕ → S)} (ho : IsOpen U) (x : ℕ → S) (hx : x ∈ U) :
    ∃ (n : ℕ) (t : Fin n → ℚ) (a : Fin n → S), box t a ⊆ U ∧ x ∈ box t a := by
  have hn := ho.mem_nhds hx
  rw [nhds_pi, Filter.mem_pi] at hn
  obtain ⟨I, hI, V, hV, hU⟩ := hn
  obtain ⟨N, hN⟩ := hI.bddAbove
  have h (i : ℕ) : ∃ t : ℚ, (x i).val < (t : ℝₗ) ∧
      (Subtype.val : S → ℝₗ) ⁻¹' Ico (x i).val (t : ℝₗ) ⊆ V i := by
    have hm := hV i
    rw [nhds_subtype_eq_comap] at hm
    exact ((SorgenfreyLine.nhds_basis_Ico_rat _).toHasBasis.comap _).mem_iff.mp hm
  choose t ht hv using h
  refine ⟨N + 1, fun i ↦ t i.val, fun i ↦ x i.val, fun y hy ↦ hU ?_, ?_⟩
  · intro i hi
    exact hv i (hy ⟨i, Nat.lt_succ_of_le (hN hi)⟩)
  · exact fun i ↦ ⟨le_rfl, ht i.val⟩

include hMA hCH

private theorem separatingCover (hS : #S ≤ ℵ₁) {U : Set (ℕ → S)} (ho : IsOpen U) :
    HasSeparatingCover U Uᶜ := by
  classical
  let T := Σ n : ℕ, Fin n → ℚ
  let A (t : T) := {a : Fin t.1 → S | box t.2 a ⊆ U}
  have hk (n : ℕ) : #(Fin n → S) ≤ ℵ₁ := by
    rw [mk_arrow, lift_uzero, lift_uzero, mk_fin]
    exact power_nat_le_max.trans (max_le hS aleph0_lt_aleph_one.le)
  choose M hcov _ hcl using fun t : T ↦
    groups hMA hCH (hk t.1) coord domain (A t)
  have : Nonempty T := ⟨⟨0, fun _ ↦ 0⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (T × ℕ)
  let V (z : T × ℕ) := ⋃ a ∈ M z.1 z.2, box z.1.2 a
  refine ⟨V ∘ e, fun x hx ↦ ?_, fun i ↦ ⟨?_, ?_⟩⟩
  · obtain ⟨n, t, a, ha, hx'⟩ := exists_box ho x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov ⟨n, t⟩ ha)
    obtain ⟨i, hi⟩ := he (⟨n, t⟩, j)
    apply mem_iUnion.mpr
    refine ⟨i, ?_⟩
    rw [Function.comp_apply, hi]
    exact mem_iUnion₂.mpr ⟨a, hj, hx'⟩
  · exact isOpen_iUnion fun a ↦ isOpen_iUnion fun _ ↦ box_open _ _
  · exact disjoint_compl_right.mono_left
      (box_closure (A := A (e i).1) (fun _ h ↦ h) (hcl (e i).1 (e i).2))

/-- Every subspace of the Sorgenfrey line of size at most ℵ₁ has perfectly normal
countable power under MA for σ-centred orders and the failure of CH. -/
public theorem power (hS : #S ≤ ℵ₁) : PerfectlyNormalSpace (ℕ → S) where
  normal A B ha hb hd := by
    apply hasSeparatingCovers_iff_separatedNhds.mp
    have h := separatingCover hMA hCH hS hb.isOpen_compl
    have k := separatingCover hMA hCH hS ha.isOpen_compl
    rw [compl_compl] at h k
    exact ⟨h.mono (disjoint_left.mp hd) Subset.rfl, k.mono (disjoint_left.mp hd.symm) Subset.rfl⟩
  closed_gdelta := by
    intro A ha
    obtain ⟨U, hcov, hu⟩ := separatingCover hMA hCH hS ha.isOpen_compl
    rw [compl_compl] at hu
    have he : A = ⋂ n, (closure (U n))ᶜ := by
      ext x
      refine ⟨fun hx ↦ mem_iInter.mpr fun n ↦ disjoint_left.mp (hu n).2.symm hx, fun hx ↦ ?_⟩
      by_contra hn
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov hn)
      exact mem_iInter.mp hx n (subset_closure hn)
    rw [he]
    exact IsGδ.iInter_of_isOpen fun _ ↦ isClosed_closure.isOpen_compl

omit hMA hCH in
/-- A small separable subspace with a nonparacompact square. -/
private theorem example_square : ∃ S : Set ℝₗ, #S ≤ ℵ₁ ∧ SeparableSpace S ∧
    ¬ ParacompactSpace (S × S) := by
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp
    (show ℵ₁ ≤ #ℝₗ from (mk_real ▸ aleph_one_le_continuum : ℵ₁ ≤ #ℝ))
  let S := A ∪ Neg.neg '' A ∪ range ((↑) : ℚ → ℝₗ)
  have hS : #S ≤ ℵ₁ :=
    (mk_union_le _ _).trans (Cardinal.add_le_of_le aleph0_lt_aleph_one.le
      ((mk_union_le _ _).trans (Cardinal.add_le_of_le aleph0_lt_aleph_one.le
        hA.le (mk_image_le.trans hA.le)))
      (mk_range_le.trans (mk_le_aleph0.trans aleph0_lt_aleph_one.le)))
  let f (q : ℚ) : S := ⟨q, Or.inr (mem_range_self q)⟩
  have hf : DenseRange f := by
    intro x
    apply closure_subtype.mpr
    rw [← range_comp]
    exact SorgenfreyLine.denseRange_ratCast x.val
  have : SeparableSpace S := hf.separableSpace'
  refine ⟨S, hS, this, fun hp ↦ ?_⟩
  let g (p : S × S) : ℝₗ × ℝₗ := (p.1.val, p.2.val)
  have hg : Continuous g := (continuous_subtypeVal.comp continuous_fst).prodMk
    (continuous_subtypeVal.comp continuous_snd)
  have hi : Function.Injective g := fun _ _ he ↦ Prod.ext
    (Subtype.ext (congrArg Prod.fst he)) (Subtype.ext (congrArg Prod.snd he))
  let K := {p : ℝₗ × ℝₗ | p.1 + p.2 = 0}
  have hd : IsDiscrete K := isDiscrete_iff_discreteTopology.mpr inferInstance
  have hc := GruenhageNyikos.countable_of_closed_discrete_of_separable_paracompact
    ((SorgenfreyLine.isClosed_antidiagonal 0).preimage hg)
    (hd.preimage hg.continuousOn hi).to_subtype
  have hm : A ⊆ (fun p : S × S ↦ p.1.val) '' (g ⁻¹' K) := by
    intro a ha
    exact ⟨(⟨a, Or.inl (Or.inl ha)⟩, ⟨-a, Or.inl (Or.inr (mem_image_of_mem _ ha))⟩),
      add_neg_cancel a, rfl⟩
  have hcount := (hc.image (fun p : S × S ↦ p.1.val)).mono hm
  exact aleph0_lt_aleph_one.not_ge (hA ▸ mk_le_aleph0_iff.mpr hcount.to_subtype)

omit hMA hCH in
private theorem square_power [PerfectlyNormalSpace (ℕ → S)] :
    PerfectlyNormalSpace (ℕ → S × S) := by
  let f (x : ℕ → S) (n : ℕ) := (x (2 * n), x (2 * n + 1))
  let g (y : ℕ → S × S) (n : ℕ) := if n % 2 = 0 then (y (n / 2)).1 else (y (n / 2)).2
  have hf : Continuous f := continuous_pi fun _ ↦
    (continuous_apply _).prodMk (continuous_apply _)
  have hg : Continuous g := by
    apply continuous_pi
    intro n
    by_cases hn : n % 2 = 0
    · simpa only [g, ite_eq_left hn] using (continuous_apply (A := fun _ : ℕ ↦ S × S) (n / 2)).fst
    · simpa only [g, ite_eq_right hn] using (continuous_apply (A := fun _ : ℕ ↦ S × S) (n / 2)).snd
  have hi : Function.LeftInverse f g := by
    intro y
    funext i
    simp only [f, g, ite_eq_left (show 2 * i % 2 = 0 by omega),
      ite_eq_right (show ¬ (2 * i + 1) % 2 = 0 by omega), show 2 * i / 2 = i by omega,
      show (2 * i + 1) / 2 = i by omega]
  exact (hi.isClosedEmbedding hf hg).isEmbedding.isInducing.perfectlyNormalSpace

omit hMA hCH in
private theorem square_of_power [ParacompactSpace (ℕ → S)] : ParacompactSpace (S × S) := by
  let f (x : ℕ → S) := (x 0, x 1)
  let g (p : S × S) (n : ℕ) := if n = 0 then p.1 else p.2
  have hi : Function.LeftInverse f g := by intro p; simp [f, g]
  have hg : Continuous g := by
    apply continuous_pi
    intro n
    by_cases hn : n = 0
    · simp only [g, ite_eq_left hn]; exact continuous_fst
    · simp only [g, ite_eq_right hn]; exact continuous_snd
  exact (hi.isClosedEmbedding
    ((continuous_apply 0).prodMk (continuous_apply 1)) hg).paracompactSpace

omit hMA hCH in
/-- TBE-OP-2982, the square example in Model 7a. -/
public theorem op2982
    (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
      ¬ (continuum.{0} = aleph 1) ∧ continuum.{0} = aleph 2) :
    RudinF2NonparacompactSeparableFirstCountableOmegaPowerT6 := by
  obtain ⟨S, hS, hsep, hp⟩ := example_square
  have := power h.2.1 h.2.2.1 hS
  exact ⟨S × S, inferInstance, inferInstance, inferInstance, inferInstance, hp, square_power⟩

omit hMA hCH in
/-- TBE-OP-2983, the line example in Model 7a. -/
public theorem op2983
    (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
      ¬ (continuum.{0} = aleph 1) ∧ continuum.{0} = aleph 2) :
    RudinF3ParacompactSeparableFirstCountableOmegaPowerNormalNotParacompact := by
  obtain ⟨S, hS, hsep, hp⟩ := example_square
  have := power h.2.1 h.2.2.1 hS
  exact ⟨S, inferInstance, inferInstance, inferInstance, hsep, inferInstance,
    inferInstance, fun _ ↦ hp square_of_power⟩

end TopologyByExample.OpenProblems.Resolved.SmallSorgenfrey
