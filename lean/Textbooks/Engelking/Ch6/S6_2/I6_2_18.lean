import Engelking.Glossary.Ch6
import Engelking.Ch2.S2_2.I2_2_8
import Engelking.Ch3.S3_1.I3_1_27
import Engelking.Ch3.S3_1.I3_1_27_a
import Engelking.Ch3.S3_1.I3_1_27_c
import Engelking.Ch3.S3_8.I3_8_1
import Engelking.Ch3.S3_8.I3_8_14
import Engelking.Ch6.S6_1.I6_1_5
import Engelking.Ch6.S6_2.I6_2_7
import Engelking.Ch6.S6_2.I6_2_11
import Engelking.Ch6.S6_2.I6_2_14
open Set Topology
namespace Engelking

universe u

/-- LOCAL DEF (Engelking 4.2.12, 4.2.D.baire-space): the Baire space of weight `m`, `B(m) = [D(m)]^{ℵ₀}`, the
countable product of the discrete space `D(m)`. Not in the glossary (see `docs/glossary/6.2.md`, gap for B(m)). -/
abbrev BaireSpaceOfWeightCh6 (m : Cardinal.{u}) : Type u := ℕ → DiscreteSpace m

/-! ## Private helpers -/

/-- Zero-dimensionality is invariant under homeomorphisms. -/
private theorem aux618_zd_of_homeo {A B : Type u} [TopologicalSpace A] [TopologicalSpace B] (e : A ≃ₜ B)
    (hA : IsZeroDimensional A) : IsZeroDimensional B := by
  obtain ⟨hne, ht1, hZ⟩ := isZeroDimensional_iff.1 hA
  have hT1 : T1Space B := e.symm.isEmbedding.t1Space
  refine isZeroDimensional_iff.2 ⟨⟨e hne.some⟩, hT1, ?_⟩
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (e.symm.isInducing.isTopologicalBasis (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hZ))
  rintro _ ⟨C, hC, rfl⟩
  exact IsClopen.preimage hC e.symm.continuous

/-- A strongly zero-dimensional space is zero-dimensional (the clopen sets form a base). -/
private theorem aux618_zd_of_szd {X : Type u} [TopologicalSpace X] (hX : IsStronglyZeroDimensional X) :
    IsZeroDimensional X := by
  obtain ⟨hne, hT, hsz⟩ := hX
  obtain ⟨ht1, hcr⟩ := hT
  have clopen_between : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ C : Set X, IsClopen C ∧ x ∈ C ∧ C ⊆ U := by
    intro x U hU hxU
    obtain ⟨f, hf, hf0, hf1⟩ := hcr x Uᶜ hU.isClosed_compl (fun h => h hxU)
    classical
    have hA : IsFunctionallyOpen {y : X | f y ≠ 1} := by
      refine ⟨fun y => unitInterval.symm (f y), unitInterval.continuous_symm.comp hf, ?_⟩
      ext y
      simp only [Set.mem_compl_iff, Set.mem_ofPred_eq, not_not, Set.mem_preimage, Set.mem_singleton_iff]
      constructor
      · intro h
        rw [h]
        exact unitInterval.symm_one
      · intro h
        apply Subtype.ext
        have h2 : (1 : ℝ) - (f y : ℝ) = 0 := by
          have := congrArg Subtype.val h
          simpa [unitInterval.coe_symm_eq] using this
        show (f y : ℝ) = 1
        linarith
    have hB : IsFunctionallyOpen {y : X | f y ≠ 0} := by
      refine ⟨f, hf, ?_⟩
      ext y
      simp
    have hcov : IsFunctionallyOpenCover ![{y : X | f y ≠ 1}, {y : X | f y ≠ 0}] := by
      refine ⟨?_, fun s => ?_⟩
      · refine Set.eq_univ_of_forall fun y => Set.mem_iUnion.2 ?_
        by_cases h : f y = 0
        · exact ⟨0, by simp [h]⟩
        · exact ⟨1, by simpa using h⟩
      · fin_cases s
        · exact hA
        · exact hB
    obtain ⟨m, V, ⟨hVcov, hVop⟩, hVref, hVdisj⟩ := hsz 2 _ hcov
    obtain ⟨i, hi⟩ := (isCover_iff_forall_exists.1 hVcov) x
    have hclosed : IsClosed (V i) := by
      rw [← isOpen_compl_iff]
      have heq : (V i)ᶜ = ⋃ j ∈ ({j : Fin m | j ≠ i} : Set (Fin m)), V j := by
        ext y
        simp only [Set.mem_compl_iff, Set.mem_iUnion, Set.mem_ofPred_eq, exists_prop]
        constructor
        · intro hy
          obtain ⟨j, hj⟩ := (isCover_iff_forall_exists.1 hVcov) y
          refine ⟨j, fun h => hy (h ▸ hj), hj⟩
        · rintro ⟨j, hji, hyj⟩ hyi
          have hd : Disjoint (V j) (V i) := Set.disjoint_iff_inter_eq_empty.2 (hVdisj j i hji)
          exact Set.disjoint_left.1 hd hyj hyi
      rw [heq]
      exact isOpen_biUnion fun j _ => hVop j
    have hsub : V i ⊆ U := by
      obtain ⟨s, hs⟩ := hVref i
      intro y hy
      by_contra hyU
      fin_cases s
      · have h1 : f y = 1 := hf1 y hyU
        exact (hs hy : f y ≠ 1) h1
      · have h1 : f x = 0 := hf0
        have hxV : x ∈ V i := hi
        exact (hs hxV : f x ≠ 0) h1
    exact ⟨V i, ⟨hclosed, hVop i⟩, hi, hsub⟩
  refine ⟨hne, ht1, {C : Set X | IsClopen C}, isBase_iff_isTopologicalBasis.2
    (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun C hC => hC.isOpen) fun a u ha hu => ?_), fun C hC => hC⟩
  obtain ⟨C, hC, haC, hCu⟩ := clopen_between a u hu ha
  exact ⟨C, hC, haC, hCu⟩

/-- A discrete space that is non-empty is zero-dimensional, via strong zero-dimensionality. -/
private theorem aux618_zd_of_discrete {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    (hne : Nonempty X) : IsZeroDimensional X := by
  refine ⟨hne, ⟨fun x => isClosed_discrete _⟩, {C : Set X | IsClopen C}, isBase_iff_isTopologicalBasis.2
    (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun C hC => hC.isOpen) fun a u ha hu => ?_), fun C hC => hC⟩
  exact ⟨{a}, isClopen_discrete _, Set.mem_singleton a, Set.singleton_subset_iff.2 ha⟩

/-- A subsingleton non-empty space is zero-dimensional. -/
private theorem aux618_zd_of_subsingleton {X : Type} [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    IsZeroDimensional X := by
  refine ⟨inferInstance, ⟨fun x => ?_⟩, {Set.univ}, isBase_iff_isTopologicalBasis.2
    (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun U hU => by rw [Set.mem_singleton_iff.1 hU]; exact isOpen_univ)
      fun a u ha hu => ⟨Set.univ, Set.mem_singleton _, Set.mem_univ a, fun z _ => by
        rw [Subsingleton.elim z a]; exact ha⟩), fun U hU => by
    rw [Set.mem_singleton_iff.1 hU]; exact isClopen_univ⟩
  have : ({x} : Set X) = Set.univ := Set.eq_univ_of_forall fun y => Subsingleton.elim y x
  rw [this]
  exact isClosed_univ

/-- The homeomorphism between the subspace of `X` lying in `A` and the subspace of `ℝ` of points of `I` with
the predicate `P`. -/
private def aux618_unitHomeo (P : ℝ → Prop) :
    ↥{t : unitInterval | P (t : ℝ)} ≃ₜ ↥{y : ℝ | y ∈ unitInterval ∧ P y} where
  toFun t := ⟨(t.1 : ℝ), t.1.2, t.2⟩
  invFun y := ⟨⟨y.1, y.2.1⟩, y.2.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := Continuous.subtype_mk (continuous_subtype_val.comp continuous_subtype_val) _
  continuous_invFun := Continuous.subtype_mk (Continuous.subtype_mk continuous_subtype_val _) _

/-- The subspace of unit-interval points satisfying `P` is zero-dimensional when the corresponding subspace of
`ℝ` is. -/
private theorem aux618_zd_unitInterval (P : ℝ → Prop)
    (hP : IsZeroDimensional ↥{y : ℝ | y ∈ unitInterval ∧ P y}) :
    IsZeroDimensional ↥{t : unitInterval | P (t : ℝ)} :=
  aux618_zd_of_homeo (aux618_unitHomeo P).symm hP

/-- The subspace of `X^S` of points with all coordinates in `A` is zero-dimensional. -/
private theorem aux618_zd_setPi {S : Type} {X : Type} [TopologicalSpace X] (A : Set X)
    (hA : IsZeroDimensional ↥A) (hne : A.Nonempty) :
    IsZeroDimensional ↥{x : S → X | ∀ s, x s ∈ A} := by
  rcases isEmpty_or_nonempty S with hS | hS
  · have : Nonempty ↥{x : S → X | ∀ s, x s ∈ A} := ⟨⟨fun s => hne.some, fun s => hne.some_mem⟩⟩
    exact aux618_zd_of_subsingleton
  · let e : ↥{x : S → X | ∀ s, x s ∈ A} ≃ₜ (S → ↥A) :=
      { toFun := fun x s => ⟨x.1 s, x.2 s⟩
        invFun := fun y => ⟨fun s => (y s).1, fun s => (y s).2⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl
        continuous_toFun := continuous_pi fun s =>
          Continuous.subtype_mk ((continuous_apply s).comp continuous_subtype_val) _
        continuous_invFun := Continuous.subtype_mk
          (continuous_pi fun s => continuous_subtype_val.comp (continuous_apply s)) _ }
    exact aux618_zd_of_homeo e.symm
      ((isZeroDimensional_pi_iff hS (fun _ : S => ↥A) (fun _ => hne.to_subtype)).2 (fun _ => hA))

/-- No interval lies in a set all of whose points are rational. -/
private theorem aux618_noInterval_of_rat {M : Set ℝ} (h : ∀ y ∈ M, ∃ q : ℚ, y = (q : ℝ)) :
    ∀ I : Set ℝ, I.OrdConnected → I.Nontrivial → ¬ I ⊆ M := by
  intro I hI hnt hsub
  obtain ⟨a, ha, b, hb, hab⟩ := hnt.exists_lt
  obtain ⟨r, hr, har, hrb⟩ := exists_irrational_btwn hab
  have hrM : r ∈ M := hsub (hI.out ha hb ⟨har.le, hrb.le⟩)
  obtain ⟨q, hq⟩ := h r hrM
  exact hr ⟨q, hq.symm⟩

/-- No interval lies in a set all of whose points are irrational. -/
private theorem aux618_noInterval_of_irr {M : Set ℝ} (h : ∀ y ∈ M, Irrational y) :
    ∀ I : Set ℝ, I.OrdConnected → I.Nontrivial → ¬ I ⊆ M := by
  intro I hI hnt hsub
  obtain ⟨a, ha, b, hb, hab⟩ := hnt.exists_lt
  obtain ⟨q, har, hrb⟩ := exists_rat_btwn hab
  have hqM : (q : ℝ) ∈ M := hsub (hI.out ha hb ⟨har.le, hrb.le⟩)
  exact h _ hqM ⟨q, rfl⟩

/-- Engelking 6.2.18. Every non-empty discrete space is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_of_discrete {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    (hne : Nonempty X) : IsStronglyZeroDimensional X := by
  classical
  have hT : IsTychonoff X := by
    refine ⟨⟨fun x => isClosed_discrete _⟩, fun x F _ hx => ⟨fun y => if y = x then 0 else 1, ?_, by simp, ?_⟩⟩
    · exact continuous_of_discreteTopology
    · intro y hy
      have : y ≠ x := fun h => hx (h ▸ hy)
      simp [this]
  refine ⟨hne, hT, ?_⟩
  intro k U hU
  refine ⟨k, fun i => {y | y ∈ U i ∧ ∀ j : Fin k, j.val < i.val → y ∉ U j},
    ⟨?_, fun i => isOpen_discrete _⟩, fun i => ⟨i, fun y hy => hy.1⟩, ?_⟩
  · refine (isCover_iff_forall_exists).2 fun y => ?_
    obtain ⟨i, hi⟩ := (isCover_iff_forall_exists.1 hU.1) y
    have hex : ∃ n : ℕ, ∃ h : n < k, y ∈ U ⟨n, h⟩ := ⟨i.val, i.isLt, hi⟩
    refine ⟨⟨Nat.find hex, (Nat.find_spec hex).1⟩, (Nat.find_spec hex).2, fun j hj hyj => ?_⟩
    exact Nat.find_min hex hj ⟨j.isLt, hyj⟩
  · intro i j hij
    have hne' : i.val ≠ j.val := fun h => hij (Fin.ext h)
    refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
    rcases Nat.lt_or_gt_of_ne hne' with h | h
    · exact hy.2.2 i h hy.1.1
    · exact hy.1.2 j h hy.2.1

/-- Engelking 6.2.18. The space `W` of ordinal numbers up to `ω₁` is compact. -/
theorem isCompactSpace_ordinalW : Engelking.IsCompactSpace OrdinalW := by
  exact ordinalW_isCompactSpace

/-- `ordinalWZero` is the least point of `W`. -/
private theorem aux618_zero_le_W (x : OrdinalW) : ordinalWZero ≤ x := by
  show (0 : Ordinal) ≤ x.1
  exact zero_le

/-- Every set `{z | z ≤ y}` is open in `W`. -/
private theorem aux618_isOpen_le_W (y : OrdinalW) : IsOpen {z : OrdinalW | z ≤ y} := by
  rw [isOpen_iff_forall_mem_open]
  intro w hw
  by_cases h0 : w = ordinalWZero
  · refine ⟨{ordinalWZero}, fun z hz => ?_, ordinalWBase_isBase.1 {ordinalWZero} (Or.inr rfl),
      Set.mem_singleton_iff.2 h0⟩
    rw [Set.mem_singleton_iff.1 hz]
    exact aux618_zero_le_W y
  · have hlt : ordinalWZero < w := lt_of_le_of_ne (aux618_zero_le_W w) (fun e => h0 e.symm)
    exact ⟨{z : OrdinalW | ordinalWZero < z ∧ z ≤ w}, fun z hz => le_trans hz.2 hw,
      ordinalWBase_isBase.1 {z : OrdinalW | ordinalWZero < z ∧ z ≤ w}
        (Or.inl ⟨ordinalWZero, w, hlt, rfl⟩), hlt, le_rfl⟩

/-- Every set `{z | x < z}` is open in `W`. -/
private theorem aux618_isOpen_gt_W (x : OrdinalW) : IsOpen {z : OrdinalW | x < z} := by
  rw [isOpen_iff_forall_mem_open]
  intro w hw
  exact ⟨{z : OrdinalW | x < z ∧ z ≤ w}, fun z hz => hz.1,
    ordinalWBase_isBase.1 {z : OrdinalW | x < z ∧ z ≤ w} (Or.inl ⟨x, w, hw, rfl⟩), hw, le_rfl⟩

/-- The segments `(y, x]` of `W` are closed. -/
private theorem aux618_isClosed_segment_W (y x : OrdinalW) :
    IsClosed {z : OrdinalW | y < z ∧ z ≤ x} := by
  rw [← isOpen_compl_iff]
  have h : ({z : OrdinalW | y < z ∧ z ≤ x} : Set OrdinalW)ᶜ = {z | z ≤ y} ∪ {z | x < z} := by
    ext z
    constructor
    · intro hz
      by_cases h1 : z ≤ y
      · exact Or.inl h1
      · exact Or.inr (not_le.1 fun h2 => hz ⟨not_le.1 h1, h2⟩)
    · rintro (h1 | h1) ⟨h2, h3⟩
      · exact absurd h2 (not_lt.2 h1)
      · exact absurd h3 (not_le.2 h1)
  rw [h]
  exact (aux618_isOpen_le_W y).union (aux618_isOpen_gt_W x)

/-- Engelking 6.2.18. The space `W` of ordinal numbers up to `ω₁` is zero-dimensional. -/
theorem isZeroDimensional_ordinalW : IsZeroDimensional OrdinalW := by
  have : T2Space OrdinalW := ordinalW_t2Space
  refine ⟨⟨ordinalWZero⟩, inferInstance, ordinalWBase, ordinalWBase_isBase, ?_⟩
  rintro U (⟨y, x, h, rfl⟩ | rfl)
  · exact ⟨aux618_isClosed_segment_W y x, ordinalWBase_isBase.1 _ (Or.inl ⟨y, x, h, rfl⟩)⟩
  · exact ⟨isClosed_singleton, ordinalWBase_isBase.1 _ (Or.inr rfl)⟩

/-- Engelking 6.2.18. The space `W` of ordinal numbers up to `ω₁` is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_ordinalW : IsStronglyZeroDimensional OrdinalW := by
  obtain ⟨h2, h3⟩ := ordinalW_isCompactSpace
  exact isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace isZeroDimensional_ordinalW
    (isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩)

/-- Engelking 6.2.18. The subspace `W₀` of countable ordinal numbers is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_ordinalW0 : IsStronglyZeroDimensional ↥ordinalW0 := by
  refine isStronglyZeroDimensional_subtype_of_extendable isStronglyZeroDimensional_ordinalW ordinalW0
    ⟨ordinalWZero, ?_⟩ ordinalW0_continuous_extendable
  exact (Ordinal.omega_pos 1).ne

/-! Helpers for the Sorgenfrey line (as in the project's proof of 3.8.14). -/

/-- The same set of reals, read with the Sorgenfrey topology. -/
private abbrev aux618_sSet (A : Set ℝ) : Set SorgenfreyLine := A

/-- An open set `W` of the Sorgenfrey line contains some `[x, q[` around each of its points. -/
private lemma aux618_sorg_isOpen_of (W : Set ℝ) (hW : ∀ y ∈ W, ∃ r : ℚ, y < r ∧ Ico y (r : ℝ) ⊆ W) :
    IsOpen (aux618_sSet W) := by
  rw [isOpen_sorgenfreyLine_iff]
  refine ⟨{I | I ∈ sorgenfreyBase ∧ I ⊆ W}, fun I hI => hI.1, ?_⟩
  refine Set.ext fun (y : ℝ) => ?_
  constructor
  · intro hy
    obtain ⟨r, hyr, hsub⟩ := hW y hy
    exact mem_sUnion.2 ⟨@Ico ℝ _ y (r : ℝ), ⟨⟨y, r, hyr, rfl⟩, hsub⟩, ⟨le_rfl, hyr⟩⟩
  · intro hy
    obtain ⟨I, ⟨-, hIW⟩, hyI⟩ := mem_sUnion.1 hy
    exact hIW hyI

private lemma aux618_sorg_isOpen_Ico (x : ℝ) (q : ℚ) : IsOpen (aux618_sSet (Ico x (q : ℝ))) :=
  aux618_sorg_isOpen_of _ fun _ hy => ⟨q, hy.2, fun _ hz => ⟨le_trans hy.1 hz.1, hz.2⟩⟩

private lemma aux618_sorg_isClosed_Ico (x : ℝ) (q : ℚ) :
    IsClosed (aux618_sSet (Ico x (q : ℝ))) := by
  refine isOpen_compl_iff.1 (aux618_sorg_isOpen_of (Ico x (q : ℝ))ᶜ fun y hy => ?_)
  by_cases h : y < x
  · obtain ⟨r, hyr, hrx⟩ := exists_rat_btwn h
    refine ⟨r, hyr, fun z hz hzI => ?_⟩
    linarith [hz.2, hzI.1]
  · have hq : (q : ℝ) ≤ y := le_of_not_gt fun hlt => hy ⟨not_lt.1 h, hlt⟩
    obtain ⟨r, hyr⟩ := exists_rat_gt y
    refine ⟨r, hyr, fun z hz hzI => ?_⟩
    linarith [hz.1, hzI.2]

private lemma aux618_sorg_isClosed_singleton (x : ℝ) : IsClosed (aux618_sSet ({x} : Set ℝ)) := by
  refine isOpen_compl_iff.1 (aux618_sorg_isOpen_of ({x} : Set ℝ)ᶜ fun y hy => ?_)
  have hyx : y ≠ x := hy
  rcases lt_or_gt_of_ne hyx with h | h
  · obtain ⟨r, hyr, hrx⟩ := exists_rat_btwn h
    refine ⟨r, hyr, fun z hz hzx => ?_⟩
    have := Set.mem_singleton_iff.1 hzx
    linarith [hz.2]
  · obtain ⟨r, hyr⟩ := exists_rat_gt y
    refine ⟨r, hyr, fun z hz hzx => ?_⟩
    have := Set.mem_singleton_iff.1 hzx
    linarith [hz.1]

/-- Engelking 6.2.18. The Sorgenfrey line is zero-dimensional. -/
theorem isZeroDimensional_sorgenfreyLine : IsZeroDimensional SorgenfreyLine := by
  refine ⟨⟨(0 : ℝ)⟩, ⟨fun x => aux618_sorg_isClosed_singleton x⟩, sorgenfreyBase, isBase_sorgenfreyBase, ?_⟩
  rintro U ⟨x, q, -, hU⟩
  have hU' : U = aux618_sSet (Ico x (q : ℝ)) := hU
  rw [hU']
  exact ⟨aux618_sorg_isClosed_Ico x q, aux618_sorg_isOpen_Ico x q⟩

/-- Engelking 6.2.18. The Sorgenfrey line is a Lindelöf space. -/
theorem isLindelofSpace_sorgenfreyLine' : IsLindelofSpace SorgenfreyLine := by
  exact isLindelofSpace_sorgenfreyLine

/-- Engelking 6.2.18. The Sorgenfrey line is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_sorgenfreyLine : IsStronglyZeroDimensional SorgenfreyLine := by
  exact isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace isZeroDimensional_sorgenfreyLine
    isLindelofSpace_sorgenfreyLine'

/-- Engelking 6.2.18. A non-empty zero-dimensional subspace of the real line contains no nondegenerate
interval. -/
theorem no_interval_of_isZeroDimensional_subtype_real {M : Set ℝ} (hM : M.Nonempty)
    (hZ : IsZeroDimensional ↥M) :
    ∀ I : Set ℝ, I.OrdConnected → I.Nontrivial → ¬ I ⊆ M := by
  have _ := hM
  intro I hIc hIn hIM
  obtain ⟨-, ht1, B, hB, hcl⟩ := hZ
  obtain ⟨a, ha, b, hb, hab⟩ := hIn.exists_lt
  have hab' : (⟨a, hIM ha⟩ : ↥M) ≠ ⟨b, hIM hb⟩ := fun h => hab.ne (congrArg Subtype.val h)
  obtain ⟨v, hvB, hav, hvsub⟩ := (isBase_iff_isTopologicalBasis.1 hB).exists_subset_of_mem_open
    (Set.mem_compl_singleton_iff.2 hab') (isOpen_compl_singleton)
  have hpre : IsPreconnected (Subtype.val ⁻¹' I : Set ↥M) := by
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
      inter_eq_right.2 hIM]
    exact hIc.isPreconnected
  have hsub := hpre.subset_isClopen (hcl v hvB) ⟨⟨a, hIM ha⟩, ha, hav⟩
  exact hvsub (hsub hb) rfl

/-- Engelking 6.2.18. A non-empty subspace of the real line that contains no nondegenerate interval is
zero-dimensional. -/
theorem isZeroDimensional_subtype_real_of_no_interval {M : Set ℝ} (hM : M.Nonempty)
    (hI : ∀ I : Set ℝ, I.OrdConnected → I.Nontrivial → ¬ I ⊆ M) :
    IsZeroDimensional ↥M := by
  have _ := hM
  have key : ∀ (O : Set ℝ), IsOpen O → ∀ x ∈ O,
      ∃ p q : ℝ, p ∉ M ∧ q ∉ M ∧ x ∈ Ioo p q ∧ Ioo p q ⊆ O := by
    intro O hO x hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hO x hx
    have hL : ¬ Ioo (x - ε) x ⊆ M :=
      hI _ Set.ordConnected_Ioo ⟨x - ε / 2, ⟨by linarith, by linarith⟩, x - ε / 4,
        ⟨by linarith, by linarith⟩, by intro h; linarith⟩
    have hR : ¬ Ioo x (x + ε) ⊆ M :=
      hI _ Set.ordConnected_Ioo ⟨x + ε / 2, ⟨by linarith, by linarith⟩, x + ε / 4,
        ⟨by linarith, by linarith⟩, by intro h; linarith⟩
    obtain ⟨p, hpI, hpM⟩ := Set.not_subset.1 hL
    obtain ⟨q, hqI, hqM⟩ := Set.not_subset.1 hR
    refine ⟨p, q, hpM, hqM, ⟨hpI.2, hqI.1⟩, fun z hz => hball ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_sub_lt_iff]
    constructor <;> linarith [hpI.1, hqI.2, hz.1, hz.2]
  let B : Set (Set ↥M) := {V | ∃ p q : ℝ, p ∉ M ∧ q ∉ M ∧ V = Subtype.val ⁻¹' Ioo p q}
  have hB_open : ∀ V ∈ B, IsOpen V := by
    rintro V ⟨p, q, -, -, rfl⟩
    exact isOpen_Ioo.preimage continuous_subtype_val
  have hB_nhds : ∀ (a : ↥M) (u : Set ↥M), a ∈ u → IsOpen u → ∃ v ∈ B, a ∈ v ∧ v ⊆ u := by
    rintro ⟨x, hx⟩ u hau hu
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hu
    obtain ⟨p, q, hp, hq, hxpq, hsub⟩ := key O hO x hau
    exact ⟨Subtype.val ⁻¹' Ioo p q, ⟨p, q, hp, hq, rfl⟩, hxpq, fun z hz => hsub hz⟩
  refine ⟨hM.to_subtype, inferInstance, B,
    isBase_iff_isTopologicalBasis.2 (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds hB_open hB_nhds), ?_⟩
  rintro V ⟨p, q, hp, hq, rfl⟩
  have heq : (Subtype.val ⁻¹' Ioo p q : Set ↥M) = Subtype.val ⁻¹' Icc p q := by
    ext z
    simp only [mem_preimage, mem_Ioo, mem_Icc]
    constructor
    · intro h
      exact ⟨h.1.le, h.2.le⟩
    · intro h
      exact ⟨lt_of_le_of_ne h.1 (fun e => hp (by rw [e]; exact z.2)),
        lt_of_le_of_ne h.2 (fun e => hq (by rw [← e]; exact z.2))⟩
  refine ⟨?_, isOpen_Ioo.preimage continuous_subtype_val⟩
  rw [heq]
  exact isClosed_Icc.preimage continuous_subtype_val

/-- Engelking 6.2.18. A non-empty subspace of the real line is zero-dimensional if and only if it is strongly
zero-dimensional. -/
theorem isZeroDimensional_iff_isStronglyZeroDimensional_subtype_real {M : Set ℝ} (hM : M.Nonempty) :
    IsZeroDimensional ↥M ↔ IsStronglyZeroDimensional ↥M := by
  have _ := hM
  have hlind : IsLindelofSpace ↥M :=
    isLindelofSpace_of_isRegularSpace_of_secondCountable (isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩)
      (secondCountable_iff.2 inferInstance)
  constructor
  · intro hZ
    exact isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hZ hlind
  · intro hS
    exact aux618_zd_of_szd hS

/-- Engelking 6.2.18. For a non-empty subspace of the real line, being strongly zero-dimensional is
equivalent to containing no nondegenerate interval. -/
theorem isStronglyZeroDimensional_subtype_real_iff_no_interval {M : Set ℝ} (hM : M.Nonempty) :
    IsStronglyZeroDimensional ↥M ↔ ∀ I : Set ℝ, I.OrdConnected → I.Nontrivial → ¬ I ⊆ M := by
  have hlind : IsLindelofSpace ↥M :=
    isLindelofSpace_of_isRegularSpace_of_secondCountable (isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩)
      (secondCountable_iff.2 inferInstance)
  constructor
  · intro hS
    exact no_interval_of_isZeroDimensional_subtype_real hM (aux618_zd_of_szd hS)
  · intro hI
    exact isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace
      (isZeroDimensional_subtype_real_of_no_interval hM hI) hlind

/-- Engelking 6.2.18. The set of rational numbers, as a subspace of the real line, is zero-dimensional. -/
theorem isZeroDimensional_rationals : IsZeroDimensional ↥(Set.range (Rat.cast : ℚ → ℝ)) := by
  refine isZeroDimensional_subtype_real_of_no_interval (Set.range_nonempty _)
    (aux618_noInterval_of_rat ?_)
  rintro y ⟨q, hq⟩
  exact ⟨q, hq.symm⟩

/-- Engelking 6.2.18. The set of irrational numbers, as a subspace of the real line, is zero-dimensional. -/
theorem isZeroDimensional_irrationals : IsZeroDimensional ↥{x : ℝ | Irrational x} := by
  refine isZeroDimensional_subtype_real_of_no_interval ⟨Real.sqrt 2, irrational_sqrt_two⟩
    (aux618_noInterval_of_irr ?_)
  intro y hy
  exact hy

/-- The subspace of `X^S` of points with all coordinates in `A` is strongly zero-dimensional when it is
zero-dimensional, `S` is countable and `X` is a second countable regular space. -/
private theorem aux618_szd_setPi {S : Type} [Countable S] {X : Type} [TopologicalSpace X] [T1Space X]
    [RegularSpace X] [SecondCountableTopology X] (A : Set X) (hA : IsZeroDimensional ↥A) (hne : A.Nonempty) :
    IsStronglyZeroDimensional ↥{x : S → X | ∀ s, x s ∈ A} := by
  have hlind : IsLindelofSpace ↥{x : S → X | ∀ s, x s ∈ A} :=
    isLindelofSpace_of_isRegularSpace_of_secondCountable (isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩)
      (secondCountable_iff.2 inferInstance)
  exact isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace (aux618_zd_setPi A hA hne) hlind

/-- The rationals of `ℝ`, as a subspace, are zero-dimensional. -/
private theorem aux618_zd_rat_real : IsZeroDimensional ↥{y : ℝ | ∃ q : ℚ, y = (q : ℝ)} :=
  isZeroDimensional_subtype_real_of_no_interval ⟨0, ⟨0, by simp⟩⟩ (aux618_noInterval_of_rat fun _ hy => hy)

/-- A point of `[0,1]` that is irrational. -/
private theorem aux618_irr_point : ∃ y : ℝ, y ∈ unitInterval ∧ Irrational y := by
  have hs := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have hs0 := Real.sqrt_nonneg 2
  have h1 : (0 : ℝ) ≤ Real.sqrt 2 - 1 := by nlinarith
  have h2 : Real.sqrt 2 - 1 ≤ 1 := by nlinarith
  have hirr : Irrational (Real.sqrt 2 - 1) := by
    have := irrational_sqrt_two.sub_natCast 1
    simpa using this
  exact ⟨Real.sqrt 2 - 1, ⟨h1, h2⟩, hirr⟩

/-- The rationals of `[0,1]`, as a subspace of `[0,1]`, are zero-dimensional. -/
private theorem aux618_zd_rat_unit :
    IsZeroDimensional ↥{y : ℝ | y ∈ unitInterval ∧ ∃ q : ℚ, y = (q : ℝ)} :=
  isZeroDimensional_subtype_real_of_no_interval ⟨0, ⟨⟨le_rfl, zero_le_one⟩, 0, by simp⟩⟩
    (aux618_noInterval_of_rat fun _ hy => hy.2)

/-- The irrationals of `[0,1]`, as a subspace, are zero-dimensional. -/
private theorem aux618_zd_irr_unit : IsZeroDimensional ↥{y : ℝ | y ∈ unitInterval ∧ Irrational y} := by
  obtain ⟨y, hy, hirr⟩ := aux618_irr_point
  exact isZeroDimensional_subtype_real_of_no_interval ⟨y, hy, hirr⟩
    (aux618_noInterval_of_irr fun _ hy => hy.2)

/-- The subspace of `[0,1]` of rational points is zero-dimensional. -/
private theorem aux618_zd_rat_cube :
    IsZeroDimensional ↥{t : unitInterval | ∃ q : ℚ, (t : ℝ) = (q : ℝ)} :=
  aux618_zd_unitInterval (fun y => ∃ q : ℚ, y = (q : ℝ)) aux618_zd_rat_unit

/-- The subspace of `[0,1]` of irrational points is zero-dimensional. -/
private theorem aux618_zd_irr_cube :
    IsZeroDimensional ↥{t : unitInterval | Irrational (t : ℝ)} :=
  aux618_zd_unitInterval Irrational aux618_zd_irr_unit

/-- Engelking 6.2.18. The points of Euclidean `n`-space with all coordinates rational form a strongly
zero-dimensional subspace. -/
theorem isStronglyZeroDimensional_rationalPoints_euclidean (n : ℕ) :
    IsStronglyZeroDimensional ↥{x : Fin n → ℝ | ∀ i, ∃ q : ℚ, x i = (q : ℝ)} :=
  aux618_szd_setPi (S := Fin n) {y : ℝ | ∃ q : ℚ, y = (q : ℝ)} aux618_zd_rat_real ⟨0, ⟨0, by simp⟩⟩

/-- Engelking 6.2.18. The points of the `n`-cube with all coordinates rational form a strongly
zero-dimensional subspace. -/
theorem isStronglyZeroDimensional_rationalPoints_cube (n : ℕ) :
    IsStronglyZeroDimensional ↥{x : Fin n → unitInterval | ∀ i, ∃ q : ℚ, (x i : ℝ) = (q : ℝ)} :=
  aux618_szd_setPi (S := Fin n) {t : unitInterval | ∃ q : ℚ, (t : ℝ) = (q : ℝ)} aux618_zd_rat_cube
    ⟨(0 : unitInterval), ⟨0, by simp⟩⟩

/-- Engelking 6.2.18. The points of the Hilbert cube with all coordinates rational form a strongly
zero-dimensional subspace. -/
theorem isStronglyZeroDimensional_rationalPoints_hilbertCube :
    IsStronglyZeroDimensional ↥{x : HilbertCube | ∀ i, ∃ q : ℚ, (x i : ℝ) = (q : ℝ)} :=
  aux618_szd_setPi (S := ℕ) {t : unitInterval | ∃ q : ℚ, (t : ℝ) = (q : ℝ)} aux618_zd_rat_cube
    ⟨(0 : unitInterval), ⟨0, by simp⟩⟩

/-- Engelking 6.2.18. The points of Euclidean `n`-space with all coordinates irrational form a strongly
zero-dimensional subspace. -/
theorem isStronglyZeroDimensional_irrationalPoints_euclidean (n : ℕ) :
    IsStronglyZeroDimensional ↥{x : Fin n → ℝ | ∀ i, Irrational (x i)} := by
  obtain ⟨y, -, hirr⟩ := aux618_irr_point
  exact aux618_szd_setPi (S := Fin n) {y : ℝ | Irrational y} isZeroDimensional_irrationals ⟨y, hirr⟩

/-- Engelking 6.2.18. The points of the `n`-cube with all coordinates irrational form a strongly
zero-dimensional subspace. -/
theorem isStronglyZeroDimensional_irrationalPoints_cube (n : ℕ) :
    IsStronglyZeroDimensional ↥{x : Fin n → unitInterval | ∀ i, Irrational (x i : ℝ)} := by
  obtain ⟨y, hy, hirr⟩ := aux618_irr_point
  exact aux618_szd_setPi (S := Fin n) {t : unitInterval | Irrational (t : ℝ)} aux618_zd_irr_cube
    ⟨⟨y, hy⟩, hirr⟩

/-- Engelking 6.2.18. The points of the Hilbert cube with all coordinates irrational form a strongly
zero-dimensional subspace. -/
theorem isStronglyZeroDimensional_irrationalPoints_hilbertCube :
    IsStronglyZeroDimensional ↥{x : HilbertCube | ∀ i, Irrational (x i : ℝ)} := by
  obtain ⟨y, hy, hirr⟩ := aux618_irr_point
  exact aux618_szd_setPi (S := ℕ) {t : unitInterval | Irrational (t : ℝ)} aux618_zd_irr_cube
    ⟨⟨y, hy⟩, hirr⟩

/-- Engelking 6.2.18. The Baire space of weight `m ≥ ℵ₀` is zero-dimensional. -/
theorem isZeroDimensional_baireSpaceOfWeight (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsZeroDimensional (BaireSpaceOfWeightCh6 m) := by
  have hne : Nonempty (DiscreteSpace m) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_discreteSpace]
    exact (Cardinal.aleph0_pos.trans_le hm).ne'
  have hZ : IsZeroDimensional (∀ _ : ULift.{u} ℕ, DiscreteSpace m) :=
    (isZeroDimensional_pi_iff ⟨ULift.up 0⟩ (fun _ : ULift.{u} ℕ => DiscreteSpace m) (fun _ => hne)).2
      (fun _ => aux618_zd_of_szd (isStronglyZeroDimensional_of_discrete hne))
  exact aux618_zd_of_homeo (Homeomorph.piCongrLeft (Y := fun _ : ℕ => DiscreteSpace m) Equiv.ulift) hZ

/-- Engelking 6.2.18 (Cited: the strong zero-dimensionality of `B(m)` is Example 7.3.14, outside the
formalized scope, decision D2). For every `m ≥ ℵ₀`, the Baire space `B(m)` is strongly zero-dimensional. -/
def Cited.baireSpaceOfWeight_isStronglyZeroDimensional : Prop :=
  ∀ m : Cardinal.{u}, Cardinal.aleph0 ≤ m → IsStronglyZeroDimensional (BaireSpaceOfWeightCh6 m)

end Engelking
