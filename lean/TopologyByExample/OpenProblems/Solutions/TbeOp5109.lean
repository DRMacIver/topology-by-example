/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# TBE-OP-5109: a Hausdorff space with countably infinite homeomorphism group

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x096NotFiniteHomeomorphismGroupAndCountableHomeH6EBDB2`.
The witness `RigidSquareChain.Chain` is the bi-infinite chain
`(ℤ × RigidSquare) / ((n, ptB) ~ (n + 1, ptA))` formed by gluing copies of the compact connected
rigid Hausdorff space `RigidSquare` end-to-end at two distinct non-attachment base points
`ptA, ptB ∈ range baseIncl`:

* `Chain` is Hausdorff (`T2Space`, hence `T0Space`).
* Integer translations `(n, r) ↦ (n + k, r)` induce autohomeomorphisms `shift k`, giving an
  injection `ℤ ↪ (Chain ≃ₜ Chain)` so `¬FiniteHomeomorphismGroup Chain`.
* The gluing points `gluePt n = [(n, ptB)] = [(n + 1, ptA)]` are precisely the points whose
  complement splits into two disjoint open sets with non-compact closures (`IsBiNoncompactCut`),
  so every autohomeomorphism `h` preserves `glueSet = range gluePt`.
* Removing `glueSet` leaves the pairwise disjoint connected open copies `openCopy n`, so `h`
  permutes them (`h '' openCopy n = openCopy (σ n)`) and maps each closed copy `copy n` onto
  `copy (σ n)`. By rigidity of `RigidSquare`, `h` acts identically on each copy, and matching
  `[(n, ptB)] = [(n + 1, ptA)]` forces `σ (n + 1) = σ n + 1`, hence `h = shift (σ 0)`.
* Thus `shift : ℤ → (Chain ≃ₜ Chain)` is surjective, giving `CountableHomeomorphismGroup Chain`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5109

open Set Filter Topology TopologicalSpace Function unitInterval
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.RigidDendriteConstruction
open TopologyByExample.RigidAttachmentsConstruction

/-- Shorthand for `RigidSquare`. -/
abbrev RS : Type := RigidSquare

namespace RigidSquareChain

/-! ### 1. Two non-attachment base points in `RigidSquare` -/

private theorem not_countable_unitInterval : ¬Countable I := by
  intro hcnt
  have hcard := Cardinal.mk_Icc_real (zero_lt_one' ℝ)
  have hle : Cardinal.mk (Icc (0 : ℝ) 1) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.2 hcnt
  rw [hcard] at hle
  have hreal : Countable ℝ := Cardinal.mk_le_aleph0_iff.1 (by rwa [Cardinal.mk_real])
  exact not_countable hreal

/-- Existence of two distinct non-attachment base points in `I × I`. -/
theorem exists_two_nonAttach :
    ∃ pA pB : I × I, pA ≠ pB ∧ pA ∉ range squareDenseSeq ∧ pB ∉ range squareDenseSeq := by
  have hnc : ¬Countable (I × I) := fun h ↦
    not_countable_unitInterval (Injective.countable (f := fun t : I ↦ (t, (0 : I)))
      fun _ _ heq ↦ congrArg Prod.fst heq)
  have hcnt : (range squareDenseSeq).Countable := countable_range _
  have hex1 : ∃ pA : I × I, pA ∉ range squareDenseSeq := by
    by_contra hall
    push Not at hall
    have huniv : range squareDenseSeq = univ := eq_univ_of_forall hall
    have : Countable (univ : Set (I × I)) := huniv ▸ hcnt.to_subtype
    exact hnc (Countable.of_equiv _ (Equiv.Set.univ _))
  obtain ⟨pA, hpA⟩ := hex1
  have hex2 : ∃ pB : I × I, pB ∉ insert pA (range squareDenseSeq) := by
    by_contra hall
    push Not at hall
    have huniv : insert pA (range squareDenseSeq) = univ := eq_univ_of_forall hall
    have hcnt' : (insert pA (range squareDenseSeq)).Countable := hcnt.insert pA
    have : Countable (univ : Set (I × I)) := huniv ▸ hcnt'.to_subtype
    exact hnc (Countable.of_equiv _ (Equiv.Set.univ _))
  obtain ⟨pB, hpB⟩ := hex2
  exact ⟨pA, pB, fun h ↦ hpB (Or.inl h.symm), hpA, fun h ↦ hpB (Or.inr h)⟩

/-- First chosen non-attachment base point in `I × I`. -/
def baseA : I × I := exists_two_nonAttach.choose

/-- Second chosen non-attachment base point in `I × I`. -/
def baseB : I × I := exists_two_nonAttach.choose_spec.choose

private theorem baseA_ne_baseB : baseA ≠ baseB :=
  exists_two_nonAttach.choose_spec.choose_spec.1

private theorem baseA_notMem : baseA ∉ range squareDenseSeq :=
  exists_two_nonAttach.choose_spec.choose_spec.2.1

private theorem baseB_notMem : baseB ∉ range squareDenseSeq :=
  exists_two_nonAttach.choose_spec.choose_spec.2.2

/-- First gluing point in `RigidSquare`. -/
def ptA : RS := RigidAttachment.baseIncl baseA

/-- Second gluing point in `RigidSquare`. -/
def ptB : RS := RigidAttachment.baseIncl baseB

private theorem ptA_ne_ptB : ptA ≠ ptB := fun h ↦
  baseA_ne_baseB (congrArg (fun x : RS ↦ x.val.1) h)

/-! ### 2. Connectedness of punctured `I × I` and `RigidSquare` -/

private theorem preconnected_punctured_sq (p : I × I) : IsPreconnected ({p}ᶜ : Set (I × I)) := by
  obtain ⟨a, ha⟩ : ∃ a : I, a ≠ p.1 := exists_ne p.1
  obtain ⟨b, hb⟩ : ∃ b : I, b ≠ p.2 := exists_ne p.2
  let col (x : I) : Set (I × I) := {x} ×ˢ univ
  let row (y : I) : Set (I × I) := univ ×ˢ {y}
  have hcol (x : I) : IsPreconnected (col x) := isPreconnected_singleton.prod isPreconnected_univ
  have hrow (y : I) : IsPreconnected (row y) := isPreconnected_univ.prod isPreconnected_singleton
  have hC {x : I} (hx : x ≠ p.1) : col x ⊆ ({p}ᶜ : Set (I × I)) := by
    rintro z hz rfl
    exact hx (mem_singleton_iff.1 hz.1).symm
  have hR {y : I} (hy : y ≠ p.2) : row y ⊆ ({p}ᶜ : Set (I × I)) := by
    rintro z hz rfl
    exact hy (mem_singleton_iff.1 hz.2).symm
  refine isPreconnected_of_forall (a, b) fun ⟨x, y⟩ hxy ↦ ?_
  by_cases hx : x = p.1
  · have hy : y ≠ p.2 := fun h ↦ hxy (Prod.ext hx h)
    exact ⟨col a ∪ row y, union_subset (hC ha) (hR hy), Or.inl ⟨rfl, trivial⟩,
      Or.inr ⟨trivial, rfl⟩, (hcol a).union (a, y) ⟨rfl, trivial⟩ ⟨trivial, rfl⟩ (hrow y)⟩
  · exact ⟨row b ∪ col x, union_subset (hR hb) (hC hx), Or.inl ⟨trivial, rfl⟩,
      Or.inr ⟨rfl, trivial⟩, (hrow b).union (x, b) ⟨trivial, rfl⟩ ⟨rfl, trivial⟩ (hcol x)⟩

private theorem exists_ne_two_unitInterval (u v : I) : ∃ w : I, w ≠ u ∧ w ≠ v := by
  have hinf : (univ : Set I).Infinite := fun hfin ↦ by
    have : Finite I := Set.finite_univ_iff.1 hfin
    exact not_countable_unitInterval inferInstance
  obtain ⟨w, -, hw⟩ := (hinf.sdiff ((finite_singleton v).insert u)).nonempty
  exact ⟨w, fun h ↦ hw (Or.inl h), fun h ↦ hw (Or.inr h)⟩

private theorem isPreconnected_square_compl_pair :
    IsPreconnected ({baseA, baseB}ᶜ : Set (I × I)) := by
  obtain ⟨x₀, hx₀A, hx₀B⟩ := exists_ne_two_unitInterval baseA.1 baseB.1
  obtain ⟨y₀, hy₀A, hy₀B⟩ := exists_ne_two_unitInterval baseA.2 baseB.2
  let col (x : I) : Set (I × I) := {x} ×ˢ univ
  let row (y : I) : Set (I × I) := univ ×ˢ {y}
  have hcol (x : I) : IsPreconnected (col x) := isPreconnected_singleton.prod isPreconnected_univ
  have hrow (y : I) : IsPreconnected (row y) := isPreconnected_univ.prod isPreconnected_singleton
  have hC {x : I} (hA : x ≠ baseA.1) (hB : x ≠ baseB.1) :
      col x ⊆ ({baseA, baseB}ᶜ : Set (I × I)) := by
    rintro z hz (rfl | rfl)
    · exact hA (mem_singleton_iff.1 hz.1).symm
    · exact hB (mem_singleton_iff.1 hz.1).symm
  have hR {y : I} (hA : y ≠ baseA.2) (hB : y ≠ baseB.2) :
      row y ⊆ ({baseA, baseB}ᶜ : Set (I × I)) := by
    rintro z hz (rfl | rfl)
    · exact hA (mem_singleton_iff.1 hz.2).symm
    · exact hB (mem_singleton_iff.1 hz.2).symm
  let spine : Set (I × I) := col x₀ ∪ row y₀
  have hspine_sub : spine ⊆ ({baseA, baseB}ᶜ : Set (I × I)) :=
    union_subset (hC hx₀A hx₀B) (hR hy₀A hy₀B)
  have hspine_conn : IsPreconnected spine :=
    (hcol x₀).union (x₀, y₀) ⟨rfl, trivial⟩ ⟨trivial, rfl⟩ (hrow y₀)
  refine isPreconnected_of_forall (x₀, y₀) fun ⟨x, y⟩ hxy ↦ ?_
  by_cases hx : x ≠ baseA.1 ∧ x ≠ baseB.1
  · refine ⟨spine ∪ col x, union_subset hspine_sub (hC hx.1 hx.2), Or.inl (Or.inl ⟨rfl, trivial⟩),
      Or.inr ⟨rfl, trivial⟩,
      hspine_conn.union (x, y₀) (Or.inr ⟨trivial, rfl⟩) ⟨rfl, trivial⟩ (hcol x)⟩
  · by_cases hy : y ≠ baseA.2 ∧ y ≠ baseB.2
    · refine ⟨spine ∪ row y, union_subset hspine_sub (hR hy.1 hy.2),
        Or.inl (Or.inl ⟨rfl, trivial⟩), Or.inr ⟨trivial, rfl⟩,
        hspine_conn.union (x₀, y) (Or.inl ⟨rfl, trivial⟩) ⟨trivial, rfl⟩ (hrow y)⟩
    · have hxyA : (x, y) ≠ baseA := fun h ↦ hxy (Or.inl h)
      have hxyB : (x, y) ≠ baseB := fun h ↦ hxy (Or.inr h)
      have hx12 : baseA.1 ≠ baseB.1 := by
        intro heq
        push Not at hx hy
        rcases eq_or_ne x baseA.1 with h1 | h1
        · rcases eq_or_ne y baseA.2 with h2 | h2
          · exact hxyA (Prod.ext h1 h2)
          · exact hxyB (Prod.ext (h1.trans heq) (hy h2))
        · exact h1 ((hx h1).trans heq.symm)
      have hy12 : baseA.2 ≠ baseB.2 := by
        intro heq
        push Not at hx hy
        rcases eq_or_ne x baseA.1 with h1 | h1
        · rcases eq_or_ne y baseA.2 with h2 | h2
          · exact hxyA (Prod.ext h1 h2)
          · exact h2 ((hy h2).trans heq.symm)
        · rcases eq_or_ne y baseA.2 with h2 | h2
          · exact hxyB (Prod.ext (hx h1) (h2.trans heq))
          · exact hxyB (Prod.ext (hx h1) (hy h2))
      let mid : I := ⟨((baseA.1 : ℝ) + (baseB.1 : ℝ)) / 2,
        by linarith [baseA.1.property.1, baseB.1.property.1],
        by linarith [baseA.1.property.2, baseB.1.property.2]⟩
      have hmidA : mid ≠ baseA.1 := fun h ↦ hx12 (Subtype.ext (by
        have := congrArg Subtype.val h; dsimp [mid] at this; linarith))
      have hmidB : mid ≠ baseB.1 := fun h ↦ hx12 (Subtype.ext (by
        have := congrArg Subtype.val h; dsimp [mid] at this; linarith))
      let seg : Set I := uIcc x mid
      have hseg_conn : IsPreconnected (seg ×ˢ ({y} : Set I)) :=
        isPreconnected_uIcc.prod isPreconnected_singleton
      have hseg_sub : seg ×ˢ ({y} : Set I) ⊆ ({baseA, baseB}ᶜ : Set (I × I)) := by
        rintro ⟨t, u⟩ ⟨ht, hu⟩ (hEq | hEq)
        · have hu' : u = y := mem_singleton_iff.1 hu
          have hty : y = baseA.2 := hu'.symm.trans (congrArg Prod.snd hEq)
          have htx : t = baseA.1 := congrArg Prod.fst hEq
          have hxB : x = baseB.1 := by
            push Not at hx
            rcases eq_or_ne x baseA.1 with h1 | h1
            · exact absurd (Prod.ext h1 hty) hxyA
            · exact hx h1
          change t ∈ uIcc x mid at ht
          rw [htx, hxB] at ht
          have ht1 : min (baseB.1 : ℝ) (mid : ℝ) ≤ (baseA.1 : ℝ) := ht.1
          have ht2 : (baseA.1 : ℝ) ≤ max (baseB.1 : ℝ) (mid : ℝ) := ht.2
          have hneR : (baseA.1 : ℝ) ≠ (baseB.1 : ℝ) := fun h ↦ hx12 (Subtype.ext h)
          dsimp [mid] at ht1 ht2
          rcases lt_or_gt_of_ne hneR with hlt | hgt
          · rw [min_eq_right (by linarith)] at ht1; linarith
          · rw [max_eq_right (by linarith)] at ht2; linarith
        · have hu' : u = y := mem_singleton_iff.1 hu
          have hty : y = baseB.2 := hu'.symm.trans (congrArg Prod.snd hEq)
          have htx : t = baseB.1 := congrArg Prod.fst hEq
          have hxA : x = baseA.1 := by
            push Not at hx
            rcases eq_or_ne x baseA.1 with h1 | h1
            · exact h1
            · exact absurd (Prod.ext (hx h1) hty) hxyB
          change t ∈ uIcc x mid at ht
          rw [htx, hxA] at ht
          have ht1 : min (baseA.1 : ℝ) (mid : ℝ) ≤ (baseB.1 : ℝ) := ht.1
          have ht2 : (baseB.1 : ℝ) ≤ max (baseA.1 : ℝ) (mid : ℝ) := ht.2
          have hneR : (baseA.1 : ℝ) ≠ (baseB.1 : ℝ) := fun h ↦ hx12 (Subtype.ext h)
          dsimp [mid] at ht1 ht2
          rcases lt_or_gt_of_ne hneR with hlt | hgt
          · rw [max_eq_right (by linarith)] at ht2; linarith
          · rw [min_eq_right (by linarith)] at ht1; linarith
      refine ⟨(spine ∪ col mid) ∪ (seg ×ˢ {y}),
        union_subset (union_subset hspine_sub (hC hmidA hmidB)) hseg_sub,
        Or.inl (Or.inl (Or.inl ⟨rfl, trivial⟩)),
        Or.inr ⟨left_mem_uIcc, rfl⟩,
        (hspine_conn.union (mid, y₀) (Or.inr ⟨trivial, rfl⟩)
          (show (mid, y₀) ∈ col mid from ⟨rfl, trivial⟩) (hcol mid)).union
          (mid, y) (Or.inr (show (mid, y) ∈ col mid from ⟨rfl, trivial⟩))
          ⟨right_mem_uIcc, rfl⟩ hseg_conn⟩

private theorem tri_succ' (k : ℕ) : tri (k + 1) = tri k + (k + 1) := by
  unfold tri
  have h1 : 2 ∣ k * (k + 1) := (Nat.even_mul_succ_self k).two_dvd
  have h2 : 2 ∣ (k + 1) * (k + 1 + 1) := (Nat.even_mul_succ_self (k + 1)).two_dvd
  have hmul : (k + 1) * (k + 1 + 1) = k * (k + 1) + 2 * (k + 1) := by ring
  omega

private theorem decodeTriAux_spec' (k n : ℕ) :
    (decodeTriAux k n).2 < (decodeTriAux k n).1 + 1 ∧
      tri (decodeTriAux k n).1 + (decodeTriAux k n).2 = tri k + n := by
  induction n using Nat.strong_induction_on generalizing k with
  | ind n ih =>
    rw [decodeTriAux]
    by_cases h : n < k + 1
    · rw [ite_eq_left h]; exact ⟨h, rfl⟩
    · rw [ite_eq_right h]
      obtain ⟨h1, h2⟩ := ih (n - (k + 1)) (by omega) (k + 1)
      refine ⟨h1, ?_⟩
      rw [h2, tri_succ']; omega

private theorem branchOf_stemEdge' (n : ℕ) : branchOf (stemEdge n) = Nat.pair 0 n := by
  have hsub : stemEdge n - 1 = tri (Nat.pair 0 n) := by
    unfold stemEdge childEdge; simp
  unfold branchOf
  rw [hsub]
  obtain ⟨h1, h2⟩ := decodeTriAux_spec' 0 (tri (Nat.pair 0 n))
  have htri0 : tri 0 = 0 := rfl
  rw [htri0, Nat.zero_add] at h2
  have hmono : Monotone tri := monotone_nat_of_le_succ fun k ↦ by rw [tri_succ']; omega
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hle : tri ((decodeTriAux 0 (tri (Nat.pair 0 n))).1 + 1) ≤ tri (Nat.pair 0 n) := hmono hlt
    rw [tri_succ'] at hle; omega
  · have hle : tri (Nat.pair 0 n + 1) ≤ tri (decodeTriAux 0 (tri (Nat.pair 0 n))).1 := hmono hgt
    rw [tri_succ'] at hle; omega

private theorem stemEdge_ne_zero' (n : ℕ) : stemEdge n ≠ 0 := by
  unfold stemEdge childEdge
  omega

private theorem parent_stemEdge' (n : ℕ) : parent (stemEdge n) = 0 := by
  have hne := stemEdge_ne_zero' n
  unfold parent
  simp only [hne, ↓reduceIte, branchOf_stemEdge', branchParent, Nat.unpair_pair]

private theorem stemEdge_injective' : Injective stemEdge := by
  intro m n h
  have h1 : branchOf (stemEdge m) = branchOf (stemEdge n) := congrArg branchOf h
  rw [branchOf_stemEdge', branchOf_stemEdge'] at h1
  have h2 := congrArg (fun k ↦ (Nat.unpair k).2) h1
  simpa [Nat.unpair_pair] using h2

private theorem isPreconnected_compl_pair_RS : IsPreconnected ({ptA, ptB}ᶜ : Set RS) := by
  have _ : PreconnectedSpace RS := RigidSquare.preconnectedSpace
  have hBconn : IsPreconnected (RigidAttachment.baseIncl '' ({baseA, baseB}ᶜ : Set (I × I)) :
      Set RS) :=
    isPreconnected_square_compl_pair.image _
      RigidAttachment.isClosedEmbedding_baseIncl.continuous.continuousOn
  have hBsub : (RigidAttachment.baseIncl '' ({baseA, baseB}ᶜ : Set (I × I)) : Set RS) ⊆
      ({ptA, ptB}ᶜ : Set RS) := by
    rintro _ ⟨q, hq, rfl⟩ (hEq | hEq)
    · exact hq (Or.inl (congrArg (fun x : RS ↦ x.val.1) hEq))
    · exact hq (Or.inr (congrArg (fun x : RS ↦ x.val.1) hEq))
  have hfiber_contra : ∀ (U V : Set RS), IsOpen U → IsOpen V →
      ({ptA, ptB}ᶜ : Set RS) ⊆ U ∪ V → Disjoint ({ptA, ptB}ᶜ ∩ U) ({ptA, ptB}ᶜ ∩ V) →
      (RigidAttachment.baseIncl '' ({baseA, baseB}ᶜ : Set (I × I)) : Set RS) ⊆ U →
      ∀ x ∈ ({ptA, ptB}ᶜ : Set RS) ∩ V, False := by
    intro U V hUo hVo hcov hdisj hBU x ⟨hxab, hxV⟩
    have hx_not_base : x.val.2 ≠ 0 := by
      intro h0
      have hxB : x ∈ (RigidAttachment.baseIncl '' ({baseA, baseB}ᶜ : Set (I × I)) : Set RS) := by
        refine ⟨x.val.1, ?_, Subtype.ext (Prod.ext rfl h0.symm)⟩
        rintro (h1 | h1)
        · exact hxab (Or.inl (Subtype.ext (Prod.ext h1 h0)))
        · exact hxab (Or.inr (Subtype.ext (Prod.ext h1 h0)))
      exact Set.disjoint_left.1 hdisj ⟨hxab, hBU hxB⟩ ⟨hxab, hxV⟩
    obtain ⟨n, hxn1, _⟩ : ∃ n : ℕ, x.val.1 = squareDenseSeq n ∧ IsSubtreePoint n x.val.2 :=
      x.property.resolve_left hx_not_base
    let Fn : Set RS := {y : RS | y.val.1 = squareDenseSeq n}
    have hFn_cl : IsClosed Fn :=
      isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const
    have hFn_ab : Fn ⊆ ({ptA, ptB}ᶜ : Set RS) := by
      rintro y hy (rfl | rfl)
      · exact baseA_notMem ⟨n, hy.symm⟩
      · exact baseB_notMem ⟨n, hy.symm⟩
    have hbase_mem_Fn : RigidAttachment.baseIncl (squareDenseSeq n) ∈ Fn := rfl
    have hbase_mem_U : RigidAttachment.baseIncl (squareDenseSeq n) ∈ U := by
      apply hBU
      refine ⟨squareDenseSeq n, ?_, rfl⟩
      rintro (h1 | h1)
      · exact baseA_notMem ⟨n, h1⟩
      · exact baseB_notMem ⟨n, h1⟩
    let Wn : Set RS := Fn ∩ V
    have hWn_cl : IsClosed Wn := by
      have heq : Wn = Fn ∩ Uᶜ := by
        ext y
        simp only [Wn, mem_inter_iff, mem_compl_iff]
        constructor
        · rintro ⟨hyF, hyV⟩
          exact ⟨hyF, fun hyU ↦ Set.disjoint_left.1 hdisj ⟨hFn_ab hyF, hyU⟩ ⟨hFn_ab hyF, hyV⟩⟩
        · rintro ⟨hyF, hyU⟩
          exact ⟨hyF, (hcov (hFn_ab hyF)).resolve_left hyU⟩
      rw [heq]
      exact hFn_cl.inter hUo.isClosed_compl
    have hWn_op : IsOpen Wn := by
      refine isOpen_iff_mem_nhds.2 fun y ⟨hy1, hyV⟩ ↦ ?_
      have hy2_ne : y.val.2 ≠ 0 := by
        intro h0
        have hyeq : y = RigidAttachment.baseIncl (squareDenseSeq n) :=
          Subtype.ext (Prod.ext hy1 h0)
        rw [hyeq] at hyV
        exact Set.disjoint_left.1 hdisj ⟨hFn_ab hbase_mem_Fn, hbase_mem_U⟩
          ⟨hFn_ab hbase_mem_Fn, hyV⟩
      obtain ⟨m, hym1, hym2⟩ := y.property.resolve_left hy2_ne
      have hpos_m : (0 : ℝ) < (y.val.2 (stemEdge m) : ℝ) := by
        rcases hym2 with h0 | ⟨_, hpos, _⟩
        · exact (hy2_ne h0).elim
        · exact hpos
      let Om : Set RS := {z : RS | (0 : ℝ) < (z.val.2 (stemEdge m) : ℝ)} ∩ V
      have hOmo : IsOpen Om :=
        (isOpen_lt continuous_const (continuous_subtypeVal.comp
          ((continuous_apply (stemEdge m)).comp
            (continuous_snd.comp continuous_subtypeVal)))).inter hVo
      refine mem_nhds_iff.2 ⟨Om, ?_, hOmo, hpos_m, hyV⟩
      rintro z ⟨hzpos, hzV⟩
      change (0 : ℝ) < (z.val.2 (stemEdge m) : ℝ) at hzpos
      refine ⟨?_, hzV⟩
      have hz2_ne : z.val.2 ≠ 0 := fun h0 ↦ by rw [h0] at hzpos; simp at hzpos
      obtain ⟨k, hzk1, hzk2⟩ := z.property.resolve_left hz2_ne
      rcases hzk2 with h0 | ⟨_, hpos_k, hd⟩
      · exact (hz2_ne h0).elim
      · have hkm : k = m := by
          by_contra hne
          have hse : stemEdge k ≠ stemEdge m := fun heq ↦ hne (stemEdge_injective' heq)
          have hdisj_sib := hd.2.2 (stemEdge k) (stemEdge m) (stemEdge_ne_zero' k)
            (stemEdge_ne_zero' m) hse ((parent_stemEdge' k).trans (parent_stemEdge' m).symm)
          rw [unshift, Function.update_of_ne (stemEdge_ne_zero' k),
            Function.update_of_ne (stemEdge_ne_zero' m)] at hdisj_sib
          rcases hdisj_sib with h0 | h0 <;> linarith
        change z.val.1 = squareDenseSeq n
        rw [hzk1, hkm, ← hym1, hy1]
    have hWn_clopen : IsClopen Wn := ⟨hWn_cl, hWn_op⟩
    have hWn_ne : Wn ≠ ∅ := Set.ne_empty_iff_nonempty.2 ⟨x, hxn1, hxV⟩
    have hWn_univ : Wn = univ := (isClopen_iff.1 hWn_clopen).resolve_left hWn_ne
    have hmem : RigidAttachment.baseIncl (squareDenseSeq n) ∈ Wn := hWn_univ ▸ mem_univ _
    exact Set.disjoint_left.1 hdisj ⟨hFn_ab hbase_mem_Fn, hbase_mem_U⟩ ⟨hFn_ab hbase_mem_Fn, hmem.2⟩
  intro U V hUo hVo hcov hUne hVne
  by_contra hdisj_emp
  have hdisj : Disjoint ({ptA, ptB}ᶜ ∩ U) ({ptA, ptB}ᶜ ∩ V) := by
    rw [Set.disjoint_iff_inter_eq_empty]
    ext z
    simp only [mem_inter_iff, mem_empty_iff_false, iff_false]
    rintro ⟨⟨hz, hzU⟩, ⟨_, hzV⟩⟩
    exact hdisj_emp ⟨z, hz, hzU, hzV⟩
  have hBU_or_BV :
      (RigidAttachment.baseIncl '' ({baseA, baseB}ᶜ : Set (I × I)) : Set RS) ⊆ U ∨
      (RigidAttachment.baseIncl '' ({baseA, baseB}ᶜ : Set (I × I)) : Set RS) ⊆ V := by
    by_contra hnot
    push Not at hnot
    obtain ⟨a, haB, haU⟩ := not_subset.1 hnot.1
    obtain ⟨b, hbB, hbV⟩ := not_subset.1 hnot.2
    have haV : a ∈ V := (hcov (hBsub haB)).resolve_left haU
    have hbU : b ∈ U := (hcov (hBsub hbB)).resolve_right hbV
    obtain ⟨c, hcB, hcU, hcV⟩ := hBconn U V hUo hVo (hBsub.trans hcov) ⟨b, hbB, hbU⟩ ⟨a, haB, haV⟩
    exact hdisj_emp ⟨c, hBsub hcB, hcU, hcV⟩
  rcases hBU_or_BV with hBU | hBV
  · obtain ⟨x, hx⟩ := hVne
    exact hfiber_contra U V hUo hVo hcov hdisj hBU x hx
  · obtain ⟨x, hx⟩ := hUne
    exact hfiber_contra V U hVo hUo (union_comm U V ▸ hcov) hdisj.symm hBV x hx

private theorem exists_preconnected_pair_avoiding (z : RS) (hzA : z ≠ ptA) (hzB : z ≠ ptB) :
    ∃ S : Set RS, IsPreconnected S ∧ ptA ∈ S ∧ ptB ∈ S ∧ z ∉ S := by
  by_cases hz0 : z.val.2 = 0
  · refine ⟨RigidAttachment.baseIncl '' ({z.val.1}ᶜ : Set (I × I)),
      (preconnected_punctured_sq z.val.1).image _
        RigidAttachment.isClosedEmbedding_baseIncl.continuous.continuousOn, ?_, ?_, ?_⟩
    · refine ⟨baseA, fun h ↦ hzA (Subtype.ext (Prod.ext h.symm hz0)), rfl⟩
    · refine ⟨baseB, fun h ↦ hzB (Subtype.ext (Prod.ext h.symm hz0)), rfl⟩
    · rintro ⟨q, hq, hqz⟩
      exact hq (congrArg (fun w : RS ↦ w.val.1) hqz)
  · refine ⟨range (RigidAttachment.baseIncl (d := squareDenseSeq)),
      isPreconnected_range RigidAttachment.isClosedEmbedding_baseIncl.continuous,
      ⟨baseA, rfl⟩, ⟨baseB, rfl⟩, ?_⟩
    rintro ⟨q, hq⟩
    exact hz0 (congrArg (fun w : RS ↦ w.val.2) hq.symm)

private theorem dense_compl_pair_RS : Dense ({ptA, ptB}ᶜ : Set RS) := by
  have _ : PreconnectedSpace RS := RigidSquare.preconnectedSpace
  have _ : T2Space RS := RigidSquare.t2Space
  rw [dense_iff_inter_open]
  intro U hUo ⟨u, hu⟩
  by_contra hemp
  have hUsub : U ⊆ ({ptA, ptB} : Set RS) := by
    intro x hx
    by_contra hxnot
    exact hemp ⟨x, hx, hxnot⟩
  have hUfin : U.Finite := ((finite_singleton ptB).insert ptA).subset hUsub
  have hUcl : IsClosed U := hUfin.isClosed
  have hUuniv : U = univ :=
    (isClopen_iff.1 ⟨hUcl, hUo⟩).resolve_left (Set.ne_empty_iff_nonempty.2 ⟨u, hu⟩)
  obtain ⟨x₀, hx₀A, hx₀B⟩ := exists_ne_two_unitInterval baseA.1 baseB.1
  have hmem : RigidAttachment.baseIncl (x₀, 0) ∈ ({ptA, ptB} : Set RS) :=
    hUsub (hUuniv ▸ mem_univ _)
  rcases hmem with h | h
  · exact hx₀A (congrArg (fun w : RS ↦ w.val.1.1) h)
  · exact hx₀B (congrArg (fun w : RS ↦ w.val.1.1) h)

/-! ### 3. The bi-infinite quotient chain `Chain` -/

/-- Gluing relation on `ℤ × RS` identifying `(n, ptB)` with `(n + 1, ptA)`. -/
def ChainRel (x y : ℤ × RS) : Prop :=
  x = y ∨ (x.2 = ptB ∧ y.2 = ptA ∧ y.1 = x.1 + 1) ∨ (x.2 = ptA ∧ y.2 = ptB ∧ x.1 = y.1 + 1)

/-- `ChainRel` is an equivalence relation. -/
theorem chainRel_equivalence : Equivalence ChainRel where
  refl _ := Or.inl rfl
  symm := by
    rintro x y (rfl | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩)
    · exact Or.inl rfl
    · exact Or.inr (Or.inr ⟨h2, h1, h3⟩)
    · exact Or.inr (Or.inl ⟨h2, h1, h3⟩)
  trans := by
    rintro ⟨m, r₁⟩ ⟨n, r₂⟩ ⟨k, r₃⟩ h1 h2
    rcases h1 with h1 | ⟨h1b, h1a, h1n⟩ | ⟨h1a, h1b, h1n⟩
    · exact h1 ▸ h2
    · rcases h2 with h2 | ⟨h2b, h2a, h2k⟩ | ⟨h2a, h2b, h2k⟩
      · exact h2 ▸ Or.inr (Or.inl ⟨h1b, h1a, h1n⟩)
      · exact absurd (h1a.symm.trans h2b) ptA_ne_ptB
      · left
        have hmk : m = k := by dsimp at h1n h2k; omega
        exact Prod.ext hmk (h1b.trans h2b.symm)
    · rcases h2 with h2 | ⟨h2b, h2a, h2k⟩ | ⟨h2a, h2b, h2k⟩
      · exact h2 ▸ Or.inr (Or.inr ⟨h1a, h1b, h1n⟩)
      · left
        have hmk : m = k := by dsimp at h1n h2k; omega
        exact Prod.ext hmk (h1a.trans h2a.symm)
      · exact absurd (h1b.symm.trans h2a) ptA_ne_ptB.symm

/-- Setoid defining `Chain`. -/
def chainSetoid : Setoid (ℤ × RS) := ⟨ChainRel, chainRel_equivalence⟩

/-- The bi-infinite chain `(ℤ × RigidSquare) / ((n, ptB) ~ (n + 1, ptA))`. -/
abbrev Chain : Type := Quotient chainSetoid

/-- Inclusion of the `n`-th copy of `RigidSquare` into `Chain`. -/
def mk (n : ℤ) (r : RS) : Chain := Quotient.mk chainSetoid (n, r)

/-- The `n`-th gluing point `[(n, ptB)] = [(n + 1, ptA)]`. -/
def gluePt (n : ℤ) : Chain := mk n ptB

/-- The `n`-th closed copy of `RigidSquare` inside `Chain`. -/
def copy (n : ℤ) : Set Chain := range (mk n)

/-- The `n`-th open interior copy `mk n '' {ptA, ptB}ᶜ`. -/
def openCopy (n : ℤ) : Set Chain := mk n '' ({ptA, ptB}ᶜ : Set RS)

/-- The set of all gluing points. -/
def glueSet : Set Chain := range gluePt

private theorem mk_eq_iff {m n : ℤ} {r₁ r₂ : RS} :
    mk m r₁ = mk n r₂ ↔
      (m = n ∧ r₁ = r₂) ∨ (r₁ = ptB ∧ r₂ = ptA ∧ n = m + 1) ∨
      (r₁ = ptA ∧ r₂ = ptB ∧ m = n + 1) := by
  change Quotient.mk chainSetoid (m, r₁) = Quotient.mk chainSetoid (n, r₂) ↔ _
  rw [Quotient.eq]
  change ChainRel (m, r₁) (n, r₂) ↔ _
  simp [ChainRel, Prod.ext_iff]

private theorem gluePt_eq_succ (n : ℤ) : gluePt n = mk (n + 1) ptA :=
  mk_eq_iff.2 (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))

private theorem mk_injective (n : ℤ) : Injective (mk n) := by
  intro r₁ r₂ h
  rcases mk_eq_iff.1 h with ⟨_, heq⟩ | ⟨_, _, h1⟩ | ⟨_, _, h1⟩
  · exact heq
  · omega
  · omega

private theorem gluePt_injective : Injective gluePt := by
  intro m n h
  rcases mk_eq_iff.1 h with ⟨hmn, _⟩ | ⟨_, h2, _⟩ | ⟨h1, _, _⟩
  · exact hmn
  · exact absurd h2.symm ptA_ne_ptB
  · exact absurd h1 ptA_ne_ptB.symm

private theorem continuous_mk (n : ℤ) : Continuous (mk n) :=
  continuous_quotient_mk'.comp (continuous_const.prodMk continuous_id)

/-- Characterization of open sets in `Chain` by slices in each copy. -/
private theorem isOpen_iff_slices {W : Set Chain} :
    IsOpen W ↔ ∀ n : ℤ, IsOpen {r : RS | mk n r ∈ W} := by
  rw [isOpen_coinduced]
  constructor
  · intro hW n
    exact hW.preimage (continuous_const.prodMk continuous_id)
  · intro hS
    have heq : Quotient.mk chainSetoid ⁻¹' W =
        ⋃ n : ℤ, ({n} : Set ℤ) ×ˢ {r : RS | mk n r ∈ W} := by
      ext ⟨m, r⟩
      simp [mk]
    change IsOpen (Quotient.mk chainSetoid ⁻¹' W)
    rw [heq]
    exact isOpen_iUnion fun n ↦ (isOpen_discrete {n}).prod (hS n)

private theorem isOpen_image_mk {n : ℤ} {U : Set RS} (hUo : IsOpen U)
    (hA : ptA ∉ U) (hB : ptB ∉ U) : IsOpen (mk n '' U) := by
  rw [isOpen_iff_slices]
  intro m
  by_cases hmn : m = n
  · subst hmn
    have heq : {r : RS | mk m r ∈ mk m '' U} = U := by
      ext r
      simp only [mem_ofPred_eq, mem_image]
      exact ⟨fun ⟨s, hs, hms⟩ ↦ (mk_injective m hms) ▸ hs, fun hr ↦ ⟨r, hr, rfl⟩⟩
    rw [heq]; exact hUo
  · have hemp : {r : RS | mk m r ∈ mk n '' U} = ∅ := by
      ext r
      simp only [mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false]
      rintro ⟨s, hsU, hms⟩
      rcases mk_eq_iff.1 hms with ⟨hnm, _⟩ | ⟨hsB, _, _⟩ | ⟨hsA, _, _⟩
      · exact hmn hnm.symm
      · exact hB (hsB ▸ hsU)
      · exact hA (hsA ▸ hsU)
    rw [hemp]; exact isOpen_empty

private theorem isOpen_openCopy (n : ℤ) : IsOpen (openCopy n) :=
  have _ : T2Space RS := RigidSquare.t2Space
  isOpen_image_mk ((finite_singleton ptB).insert ptA).isClosed.isOpen_compl
    (fun h ↦ h (Or.inl rfl)) (fun h ↦ h (Or.inr rfl))

private theorem isOpen_glueNhd {n : ℤ} {Ub Ua : Set RS} (hUbo : IsOpen Ub) (hUao : IsOpen Ua)
    (hUbB : ptB ∈ Ub) (hUbA : ptA ∉ Ub) (hUaA : ptA ∈ Ua) (hUaB : ptB ∉ Ua) :
    IsOpen (mk n '' Ub ∪ mk (n + 1) '' Ua) := by
  rw [isOpen_iff_slices]
  intro m
  by_cases hm1 : m = n
  · subst hm1
    have heq : {r : RS | mk m r ∈ mk m '' Ub ∪ mk (m + 1) '' Ua} = Ub := by
      ext r
      simp only [mem_ofPred_eq, mem_union, mem_image]
      constructor
      · rintro (⟨s, hs, hms⟩ | ⟨s, hs, hms⟩)
        · exact (mk_injective m hms) ▸ hs
        · rcases mk_eq_iff.1 hms with ⟨h1, _⟩ | ⟨hsB, _, _⟩ | ⟨_, hrB, _⟩
          · omega
          · exact (hUaB (hsB ▸ hs)).elim
          · exact hrB ▸ hUbB
      · intro hr; exact Or.inl ⟨r, hr, rfl⟩
    rw [heq]; exact hUbo
  · by_cases hm2 : m = n + 1
    · subst hm2
      have heq : {r : RS | mk (n + 1) r ∈ mk n '' Ub ∪ mk (n + 1) '' Ua} = Ua := by
        ext r
        simp only [mem_ofPred_eq, mem_union, mem_image]
        constructor
        · rintro (⟨s, hs, hms⟩ | ⟨s, hs, hms⟩)
          · rcases mk_eq_iff.1 hms with ⟨h1, _⟩ | ⟨_, hrA, _⟩ | ⟨hsA, _, _⟩
            · omega
            · exact hrA ▸ hUaA
            · exact (hUbA (hsA ▸ hs)).elim
          · exact (mk_injective (n + 1) hms) ▸ hs
        · intro hr; exact Or.inr ⟨r, hr, rfl⟩
      rw [heq]; exact hUao
    · have hemp : {r : RS | mk m r ∈ mk n '' Ub ∪ mk (n + 1) '' Ua} = ∅ := by
        ext r
        simp only [mem_ofPred_eq, mem_union, mem_image, mem_empty_iff_false, iff_false]
        rintro (⟨s, hs, hms⟩ | ⟨s, hs, hms⟩)
        · rcases mk_eq_iff.1 hms with ⟨h1, _⟩ | ⟨_, _, h1⟩ | ⟨hsA, _, _⟩
          · exact hm1 h1.symm
          · exact hm2 h1
          · exact hUbA (hsA ▸ hs)
        · rcases mk_eq_iff.1 hms with ⟨h1, _⟩ | ⟨hsB, _, _⟩ | ⟨_, _, h1⟩
          · exact hm2 h1.symm
          · exact hUaB (hsB ▸ hs)
          · exact hm1 (by omega)
      rw [hemp]; exact isOpen_empty

private theorem mem_glueSet_iff_not_openCopy (x : Chain) :
    x ∈ glueSet ↔ ∀ n : ℤ, x ∉ openCopy n := by
  induction x using Quotient.inductionOn with
  | h p =>
    rcases p with ⟨m, r⟩
    change mk m r ∈ glueSet ↔ ∀ n : ℤ, mk m r ∉ openCopy n
    constructor
    · rintro ⟨k, hk⟩ n ⟨s, hs, hns⟩
      have heq : mk k ptB = mk n s := hk.trans hns.symm
      rcases mk_eq_iff.1 heq with ⟨_, hBs⟩ | ⟨_, hAs, _⟩ | ⟨hBA, _, _⟩
      · exact hs (Or.inr hBs.symm)
      · exact hs (Or.inl hAs)
      · exact ptA_ne_ptB hBA.symm
    · intro hall
      by_cases hrA : r = ptA
      · subst hrA
        refine ⟨m - 1, ?_⟩
        rw [gluePt_eq_succ]
        have : m - 1 + 1 = m := by omega
        rw [this]
      · by_cases hrB : r = ptB
        · subst hrB; exact ⟨m, rfl⟩
        · exact (hall m ⟨r, fun h ↦ h.elim hrA hrB, rfl⟩).elim

private theorem openCopy_disjoint {m n : ℤ} (hmn : m ≠ n) :
    Disjoint (openCopy m) (openCopy n) := by
  rw [Set.disjoint_left]
  rintro x ⟨r₁, hr₁, rfl⟩ ⟨r₂, hr₂, h2⟩
  rcases mk_eq_iff.1 h2 with ⟨hnm, _⟩ | ⟨hB, _, _⟩ | ⟨hA, _, _⟩
  · exact hmn hnm.symm
  · exact hr₂ (Or.inr hB)
  · exact hr₂ (Or.inl hA)

/-- `Chain` is Hausdorff. -/
instance : T2Space Chain := by
  have _ : T2Space RS := RigidSquare.t2Space
  refine t2Space_iff_disjoint_nhds.2 fun x y hxy ↦ ?_
  by_cases hx : x ∈ glueSet
  · obtain ⟨m, rfl⟩ := hx
    by_cases hy : y ∈ glueSet
    · obtain ⟨n, rfl⟩ := hy
      have hmn : m ≠ n := fun h ↦ hxy (h ▸ rfl)
      obtain ⟨OA, OB, hOAo, hOBo, hA, hB, hAB⟩ := t2_separation ptA_ne_ptB
      have hAnotB : ptA ∉ OB := fun h ↦ Set.disjoint_left.1 hAB hA h
      have hBnotA : ptB ∉ OA := fun h ↦ Set.disjoint_left.1 hAB h hB
      let Nm : Set Chain := mk m '' OB ∪ mk (m + 1) '' OA
      let Nn : Set Chain := mk n '' OB ∪ mk (n + 1) '' OA
      have hNmo : IsOpen Nm := isOpen_glueNhd hOBo hOAo hB hAnotB hA hBnotA
      have hNno : IsOpen Nn := isOpen_glueNhd hOBo hOAo hB hAnotB hA hBnotA
      have hdisj : Disjoint Nm Nn := by
        rw [Set.disjoint_left]
        rintro z (⟨b₁, hb₁, rfl⟩ | ⟨a₁, ha₁, rfl⟩) (⟨b₂, hb₂, h2⟩ | ⟨a₂, ha₂, h2⟩)
        · rcases mk_eq_iff.1 h2 with ⟨hnm, _⟩ | ⟨h2B, h1A, _⟩ | ⟨h2A, _, _⟩
          · exact hmn hnm.symm
          · exact hAnotB (h1A ▸ hb₁)
          · exact hAnotB (h2A ▸ hb₂)
        · rcases mk_eq_iff.1 h2 with ⟨_, h21⟩ | ⟨h2B, _, _⟩ | ⟨_, _, h1⟩
          · exact Set.disjoint_left.1 hAB ha₂ (h21 ▸ hb₁)
          · exact hBnotA (h2B ▸ ha₂)
          · exact hmn (by omega)
        · rcases mk_eq_iff.1 h2 with ⟨_, h21⟩ | ⟨_, _, h1⟩ | ⟨h2A, _, _⟩
          · exact Set.disjoint_left.1 hAB ha₁ (h21.symm ▸ hb₂)
          · exact hmn (by omega)
          · exact hAnotB (h2A ▸ hb₂)
        · rcases mk_eq_iff.1 h2 with ⟨h1, _⟩ | ⟨h2B, _, _⟩ | ⟨_, h1B, _⟩
          · exact hmn (by omega)
          · exact hBnotA (h2B ▸ ha₂)
          · exact hBnotA (h1B ▸ ha₁)
      exact Filter.disjoint_of_disjoint_of_mem hdisj
        (hNmo.mem_nhds (Or.inl ⟨ptB, hB, rfl⟩)) (hNno.mem_nhds (Or.inl ⟨ptB, hB, rfl⟩))
    · have hynot : ∃ n : ℤ, y ∈ openCopy n := by
        by_contra hall; push Not at hall
        exact hy ((mem_glueSet_iff_not_openCopy y).2 hall)
      obtain ⟨n, r, hrab, rfl⟩ := hynot
      have hrA : r ≠ ptA := fun h ↦ hrab (Or.inl h)
      have hrB : r ≠ ptB := fun h ↦ hrab (Or.inr h)
      obtain ⟨O1, O2, hO1o, hO2o, hA1, hB2, h12⟩ := t2_separation ptA_ne_ptB
      obtain ⟨OA', Or1, hOA'o, hOr1o, hA', hr1, hAr⟩ := t2_separation hrA.symm
      obtain ⟨OB', Or2, hOB'o, hOr2o, hB', hr2, hBr⟩ := t2_separation hrB.symm
      let OA := O1 ∩ OA'
      let OB := O2 ∩ OB'
      let O_r := Or1 ∩ Or2
      have hOAo : IsOpen OA := hO1o.inter hOA'o
      have hOBo : IsOpen OB := hO2o.inter hOB'o
      have hOro : IsOpen O_r := hOr1o.inter hOr2o
      have hAnotB : ptA ∉ OB := fun h ↦ Set.disjoint_left.1 h12 hA1 h.1
      have hBnotA : ptB ∉ OA := fun h ↦ Set.disjoint_left.1 h12 h.1 hB2
      have hAnotr : ptA ∉ O_r := fun h ↦ Set.disjoint_left.1 hAr hA' h.1
      have hBnotr : ptB ∉ O_r := fun h ↦ Set.disjoint_left.1 hBr hB' h.2
      let Nm := mk m '' OB ∪ mk (m + 1) '' OA
      let Nr := mk n '' O_r
      have hNmo : IsOpen Nm := isOpen_glueNhd hOBo hOAo ⟨hB2, hB'⟩ hAnotB ⟨hA1, hA'⟩ hBnotA
      have hNro : IsOpen Nr := isOpen_image_mk hOro hAnotr hBnotr
      have hdisj : Disjoint Nm Nr := by
        rw [Set.disjoint_left]
        rintro z (⟨b, hb, rfl⟩ | ⟨a, ha, rfl⟩) ⟨s, hs, h2⟩
        · rcases mk_eq_iff.1 h2 with ⟨_, hsb⟩ | ⟨hsB, _, _⟩ | ⟨hsA, _, _⟩
          · exact Set.disjoint_left.1 hBr hb.2 (hsb ▸ hs.2)
          · exact hBnotr (hsB ▸ hs)
          · exact hAnotr (hsA ▸ hs)
        · rcases mk_eq_iff.1 h2 with ⟨_, hsa⟩ | ⟨hsB, _, _⟩ | ⟨hsA, _, _⟩
          · exact Set.disjoint_left.1 hAr ha.2 (hsa ▸ hs.1)
          · exact hBnotr (hsB ▸ hs)
          · exact hAnotr (hsA ▸ hs)
      exact Filter.disjoint_of_disjoint_of_mem hdisj
        (hNmo.mem_nhds (Or.inl ⟨ptB, ⟨hB2, hB'⟩, rfl⟩)) (hNro.mem_nhds ⟨r, ⟨hr1, hr2⟩, rfl⟩)
  · have hxnot : ∃ m : ℤ, x ∈ openCopy m := by
      by_contra hall; push Not at hall
      exact hx ((mem_glueSet_iff_not_openCopy x).2 hall)
    obtain ⟨m, r₁, hr₁ab, rfl⟩ := hxnot
    by_cases hy : y ∈ glueSet
    · obtain ⟨n, rfl⟩ := hy
      have hrA : r₁ ≠ ptA := fun h ↦ hr₁ab (Or.inl h)
      have hrB : r₁ ≠ ptB := fun h ↦ hr₁ab (Or.inr h)
      obtain ⟨O1, O2, hO1o, hO2o, hA1, hB2, h12⟩ := t2_separation ptA_ne_ptB
      obtain ⟨OA', Or1, hOA'o, hOr1o, hA', hr1, hAr⟩ := t2_separation hrA.symm
      obtain ⟨OB', Or2, hOB'o, hOr2o, hB', hr2, hBr⟩ := t2_separation hrB.symm
      let OA := O1 ∩ OA'
      let OB := O2 ∩ OB'
      let O_r := Or1 ∩ Or2
      have hOAo : IsOpen OA := hO1o.inter hOA'o
      have hOBo : IsOpen OB := hO2o.inter hOB'o
      have hOro : IsOpen O_r := hOr1o.inter hOr2o
      have hAnotB : ptA ∉ OB := fun h ↦ Set.disjoint_left.1 h12 hA1 h.1
      have hBnotA : ptB ∉ OA := fun h ↦ Set.disjoint_left.1 h12 h.1 hB2
      have hAnotr : ptA ∉ O_r := fun h ↦ Set.disjoint_left.1 hAr hA' h.1
      have hBnotr : ptB ∉ O_r := fun h ↦ Set.disjoint_left.1 hBr hB' h.2
      let Nr := mk m '' O_r
      let Nn := mk n '' OB ∪ mk (n + 1) '' OA
      have hNro : IsOpen Nr := isOpen_image_mk hOro hAnotr hBnotr
      have hNno : IsOpen Nn := isOpen_glueNhd hOBo hOAo ⟨hB2, hB'⟩ hAnotB ⟨hA1, hA'⟩ hBnotA
      have hdisj : Disjoint Nr Nn := by
        rw [Set.disjoint_left]
        rintro z ⟨s, hs, rfl⟩ (⟨b, hb, h2⟩ | ⟨a, ha, h2⟩)
        · rcases mk_eq_iff.1 h2 with ⟨_, hbs⟩ | ⟨_, hsA, _⟩ | ⟨_, hsB, _⟩
          · exact Set.disjoint_left.1 hBr hb.2 (hbs.symm ▸ hs.2)
          · exact hAnotr (hsA ▸ hs)
          · exact hBnotr (hsB ▸ hs)
        · rcases mk_eq_iff.1 h2 with ⟨_, has⟩ | ⟨_, hsA, _⟩ | ⟨_, hsB, _⟩
          · exact Set.disjoint_left.1 hAr ha.2 (has.symm ▸ hs.1)
          · exact hAnotr (hsA ▸ hs)
          · exact hBnotr (hsB ▸ hs)
      exact Filter.disjoint_of_disjoint_of_mem hdisj
        (hNro.mem_nhds ⟨r₁, ⟨hr1, hr2⟩, rfl⟩) (hNno.mem_nhds (Or.inl ⟨ptB, ⟨hB2, hB'⟩, rfl⟩))
    · have hynot : ∃ n : ℤ, y ∈ openCopy n := by
        by_contra hall; push Not at hall
        exact hy ((mem_glueSet_iff_not_openCopy y).2 hall)
      obtain ⟨n, r₂, hr₂ab, rfl⟩ := hynot
      by_cases hmn : m = n
      · subst hmn
        have hr12 : r₁ ≠ r₂ := fun h ↦ hxy (h ▸ rfl)
        obtain ⟨U, V, hUo, hVo, hr1U, hr2V, hUV⟩ := t2_separation hr12
        let U' := U ∩ ({ptA, ptB}ᶜ : Set RS)
        let V' := V ∩ ({ptA, ptB}ᶜ : Set RS)
        have hclo : IsOpen ({ptA, ptB}ᶜ : Set RS) :=
          ((finite_singleton ptB).insert ptA).isClosed.isOpen_compl
        have hU'o : IsOpen (mk m '' U') := isOpen_image_mk (hUo.inter hclo)
          (fun h ↦ h.2 (Or.inl rfl)) (fun h ↦ h.2 (Or.inr rfl))
        have hV'o : IsOpen (mk m '' V') := isOpen_image_mk (hVo.inter hclo)
          (fun h ↦ h.2 (Or.inl rfl)) (fun h ↦ h.2 (Or.inr rfl))
        have hdisj : Disjoint (mk m '' U') (mk m '' V') := by
          rw [Set.disjoint_left]
          rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hba⟩
          exact Set.disjoint_left.1 hUV ha.1 ((mk_injective m hba) ▸ hb.1)
        exact Filter.disjoint_of_disjoint_of_mem hdisj
          (hU'o.mem_nhds ⟨r₁, ⟨hr1U, hr₁ab⟩, rfl⟩) (hV'o.mem_nhds ⟨r₂, ⟨hr2V, hr₂ab⟩, rfl⟩)
      · exact Filter.disjoint_of_disjoint_of_mem (openCopy_disjoint hmn)
          ((isOpen_openCopy m).mem_nhds ⟨r₁, hr₁ab, rfl⟩)
          ((isOpen_openCopy n).mem_nhds ⟨r₂, hr₂ab, rfl⟩)

private theorem isClosedEmbedding_mk (n : ℤ) : Topology.IsClosedEmbedding (mk n) := by
  have _ : CompactSpace RS := RigidSquare.compactSpace
  exact (continuous_mk n).isClosedEmbedding (mk_injective n)

private theorem isCompact_copy (n : ℤ) : IsCompact (copy n) := by
  have _ : CompactSpace RS := RigidSquare.compactSpace
  exact isCompact_range (continuous_mk n)

private theorem isClosed_copy (n : ℤ) : IsClosed (copy n) :=
  (isClosedEmbedding_mk n).isClosed_range

/-! ### 4. Integer shifts `shift : ℤ → (Chain ≃ₜ Chain)` -/

/-- Translation by `k : ℤ` along `Chain`. -/
def shiftFun (k : ℤ) : Chain → Chain :=
  Quotient.lift (fun p : ℤ × RS ↦ mk (p.1 + k) p.2) (by
    rintro ⟨m, r₁⟩ ⟨n, r₂⟩ h
    rcases h with h | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
    · exact congrArg (fun p : ℤ × RS ↦ mk (p.1 + k) p.2) h
    · exact mk_eq_iff.2 (Or.inr (Or.inl ⟨h1, h2, by dsimp at h3 ⊢; omega⟩))
    · exact mk_eq_iff.2 (Or.inr (Or.inr ⟨h1, h2, by dsimp at h3 ⊢; omega⟩)))

private theorem shiftFun_mk (k n : ℤ) (r : RS) : shiftFun k (mk n r) = mk (n + k) r := rfl

/-- `shiftFun k` is continuous. -/
theorem continuous_shiftFun (k : ℤ) : Continuous (shiftFun k) :=
  continuous_quot_lift _ (continuous_quotient_mk'.comp
    (((continuous_fst.add continuous_const) : Continuous (fun p : ℤ × RS ↦ p.1 + k)).prodMk
      continuous_snd))

/-- Integer shift autohomeomorphism `[(n, r)] ↦ [(n + k, r)]`. -/
def shift (k : ℤ) : Chain ≃ₜ Chain where
  toEquiv :=
    { toFun := shiftFun k
      invFun := shiftFun (-k)
      left_inv := fun x ↦ by
        induction x using Quotient.inductionOn with
        | h p =>
          change mk (p.1 + k + -k) p.2 = mk p.1 p.2
          have : p.1 + k + -k = p.1 := by omega
          rw [this]
      right_inv := fun x ↦ by
        induction x using Quotient.inductionOn with
        | h p =>
          change mk (p.1 + -k + k) p.2 = mk p.1 p.2
          have : p.1 + -k + k = p.1 := by omega
          rw [this] }
  continuous_toFun := continuous_shiftFun k
  continuous_invFun := continuous_shiftFun (-k)

private theorem shift_injective : Injective shift := by
  intro k₁ k₂ h
  have h0 := congrArg (fun f : Chain ≃ₜ Chain ↦ f (gluePt 0)) h
  change gluePt (0 + k₁) = gluePt (0 + k₂) at h0
  have := gluePt_injective h0
  omega

/-- `Chain` does not have a finite homeomorphism group. -/
theorem not_finiteHomeo : ¬FiniteHomeomorphismGroup Chain := by
  intro hfin
  have := hfin.out
  exact not_finite_iff_infinite.2 (inferInstance : Infinite ℤ)
    (Finite.of_injective shift shift_injective)

/-! ### 5. Topological characterization of `glueSet` via `IsBiNoncompactCut` -/

/-- A point `z` separates `Chain` into two disjoint open sets with non-compact closures. -/
def IsBiNoncompactCut (z : Chain) : Prop :=
  ∃ U V : Set Chain, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = {z}ᶜ ∧
    ¬IsCompact (closure U) ∧ ¬IsCompact (closure V)

private theorem isBiNoncompactCut_map (h : Chain ≃ₜ Chain) (z : Chain) :
    IsBiNoncompactCut (h z) ↔ IsBiNoncompactCut z := by
  have hfwd : ∀ (k : Chain ≃ₜ Chain) (w : Chain),
      IsBiNoncompactCut w → IsBiNoncompactCut (k w) := by
    rintro k w ⟨U, V, hUo, hVo, hdisj, hcov, hUc, hVc⟩
    refine ⟨k '' U, k '' V, k.isOpenMap U hUo, k.isOpenMap V hVo,
      Set.disjoint_image_of_injective k.injective hdisj, ?_, ?_, ?_⟩
    · rw [← image_union, hcov, Set.image_compl_eq k.bijective, image_singleton]
    · intro hc
      rw [← k.image_closure] at hc
      exact hUc (k.isCompact_image.1 hc)
    · intro hc
      rw [← k.image_closure] at hc
      exact hVc (k.isCompact_image.1 hc)
  exact ⟨fun hz ↦ by simpa using hfwd h.symm (h z) hz, hfwd h z⟩

private theorem isClosed_glueSet : IsClosed glueSet := by
  rw [← isOpen_compl_iff]
  have heq : glueSetᶜ = ⋃ n : ℤ, openCopy n := by
    ext x
    simp only [mem_compl_iff, mem_glueSet_iff_not_openCopy, mem_iUnion]
    push Not
    rfl
  rw [heq]
  exact isOpen_iUnion isOpen_openCopy

private theorem not_isCompact_of_infinite_gluePts {K : Set Chain}
    (hinf : {m : ℤ | gluePt m ∈ K}.Infinite) : ¬IsCompact K := by
  have _ : T2Space RS := RigidSquare.t2Space
  intro hKc
  obtain ⟨OA, OB, hOAo, hOBo, hA, hB, hAB⟩ := t2_separation ptA_ne_ptB
  have hAnotB : ptA ∉ OB := fun h ↦ Set.disjoint_left.1 hAB hA h
  have hBnotA : ptB ∉ OA := fun h ↦ Set.disjoint_left.1 hAB h hB
  let U : Option ℤ → Set Chain := fun o ↦
    match o with
    | none => glueSetᶜ
    | some n => mk n '' OB ∪ mk (n + 1) '' OA
  have hUo : ∀ o, IsOpen (U o) := fun o ↦ by
    cases o with
    | none => exact isClosed_glueSet.isOpen_compl
    | some n => exact isOpen_glueNhd hOBo hOAo hB hAnotB hA hBnotA
  have hcov : K ⊆ ⋃ o : Option ℤ, U o := fun x _ ↦ by
    by_cases hx : x ∈ glueSet
    · obtain ⟨n, rfl⟩ := hx
      exact mem_iUnion.2 ⟨some n, Or.inl ⟨ptB, hB, rfl⟩⟩
    · exact mem_iUnion.2 ⟨none, hx⟩
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover U hUo hcov
  let F : Set ℤ := {m : ℤ | some m ∈ t}
  have hFfin : F.Finite := by
    have hsub : F ⊆ (fun o : Option ℤ ↦ o.getD 0) '' (t : Set (Option ℤ)) := by
      intro m hm
      exact ⟨some m, hm, rfl⟩
    exact (t.finite_toSet.image _).subset hsub
  obtain ⟨m, hmK, hmF⟩ := (hinf.sdiff hFfin).nonempty
  obtain ⟨o, hot, hmo⟩ := mem_iUnion₂.1 (ht hmK)
  cases o with
  | none => exact hmo ⟨m, rfl⟩
  | some n =>
    have hmn : m = n := by
      rcases hmo with ⟨b, hb, h2⟩ | ⟨a, ha, h2⟩
      · rcases mk_eq_iff.1 h2 with ⟨hnm, _⟩ | ⟨_, hBA, _⟩ | ⟨hbA, _, _⟩
        · exact hnm.symm
        · exact absurd hBA.symm ptA_ne_ptB
        · exact (hAnotB (hbA ▸ hb)).elim
      · rcases mk_eq_iff.1 h2 with ⟨_, hAB'⟩ | ⟨haB, _, _⟩ | ⟨_, _, h1⟩
        · exact (hBnotA (hAB' ▸ ha)).elim
        · exact (hBnotA (haB ▸ ha)).elim
        · omega
    exact hmF (hmn ▸ hot)

/-- Every gluing point satisfies `IsBiNoncompactCut`. -/
private theorem isBiNoncompactCut_gluePt (n : ℤ) : IsBiNoncompactCut (gluePt n) := by
  have _ : T2Space RS := RigidSquare.t2Space
  let L : Set Chain := (⋃ m ≤ n, copy m) \ {gluePt n}
  let Rset : Set Chain := (⋃ m ≥ n + 1, copy m) \ {gluePt n}
  have hLo : IsOpen L := by
    rw [isOpen_iff_slices]
    intro k
    by_cases hk : k < n
    · have heq : {r : RS | mk k r ∈ L} = univ := by
        ext r
        simp only [L, mem_ofPred_eq, Set.mem_sdiff, mem_iUnion, mem_singleton_iff, mem_univ,
          iff_true]
        refine ⟨⟨k, hk.le, r, rfl⟩, fun h ↦ ?_⟩
        rcases mk_eq_iff.1 h with ⟨hkn, _⟩ | ⟨_, hBA, _⟩ | ⟨_, _, hkn⟩
        · omega
        · exact ptA_ne_ptB hBA.symm
        · omega
      rw [heq]; exact isOpen_univ
    · by_cases hkeq : k = n
      · subst hkeq
        have heq : {r : RS | mk k r ∈ L} = ({ptB}ᶜ : Set RS) := by
          ext r
          simp only [L, mem_ofPred_eq, Set.mem_sdiff, mem_iUnion, mem_singleton_iff, mem_compl_iff]
          constructor
          · rintro ⟨_, hne⟩ rfl; exact hne rfl
          · intro hne
            exact ⟨⟨k, le_rfl, r, rfl⟩, fun h ↦ hne (mk_injective k h)⟩
        rw [heq]; exact isClosed_singleton.isOpen_compl
      · have hkgt : n + 1 ≤ k := by omega
        have hemp : {r : RS | mk k r ∈ L} = ∅ := by
          ext r
          simp only [L, mem_ofPred_eq, Set.mem_sdiff, mem_iUnion, mem_singleton_iff,
            mem_empty_iff_false, iff_false, not_and, not_not]
          rintro ⟨m, hmn, s, hms⟩
          rcases mk_eq_iff.1 hms with ⟨hmk, _⟩ | ⟨hsB, _, hmk⟩ | ⟨_, _, hmk⟩
          · omega
          · have hmn' : m = n := by omega
            subst hmn' hsB
            exact hms.symm
          · omega
        rw [hemp]; exact isOpen_empty
  have hRo : IsOpen Rset := by
    rw [isOpen_iff_slices]
    intro k
    by_cases hk : n + 1 < k
    · have heq : {r : RS | mk k r ∈ Rset} = univ := by
        ext r
        simp only [Rset, mem_ofPred_eq, Set.mem_sdiff, mem_iUnion, mem_singleton_iff, mem_univ,
          iff_true]
        refine ⟨⟨k, hk.le, r, rfl⟩, fun h ↦ ?_⟩
        rcases mk_eq_iff.1 h with ⟨hkn, _⟩ | ⟨_, hBA, _⟩ | ⟨_, _, hkn⟩
        · omega
        · exact ptA_ne_ptB hBA.symm
        · omega
      rw [heq]; exact isOpen_univ
    · by_cases hkeq : k = n + 1
      · subst hkeq
        have heq : {r : RS | mk (n + 1) r ∈ Rset} = ({ptA}ᶜ : Set RS) := by
          ext r
          simp only [Rset, mem_ofPred_eq, Set.mem_sdiff, mem_iUnion, mem_singleton_iff,
            mem_compl_iff]
          constructor
          · rintro ⟨_, hne⟩ rfl; exact hne (gluePt_eq_succ n).symm
          · intro hne
            refine ⟨⟨n + 1, le_rfl, r, rfl⟩, fun h ↦ hne ?_⟩
            rw [gluePt_eq_succ] at h
            exact mk_injective (n + 1) h
        rw [heq]; exact isClosed_singleton.isOpen_compl
      · have hklt : k ≤ n := by omega
        have hemp : {r : RS | mk k r ∈ Rset} = ∅ := by
          ext r
          simp only [Rset, mem_ofPred_eq, Set.mem_sdiff, mem_iUnion, mem_singleton_iff,
            mem_empty_iff_false, iff_false, not_and, not_not]
          rintro ⟨m, hmn, s, hms⟩
          rcases mk_eq_iff.1 hms with ⟨hmk, _⟩ | ⟨_, _, hmk⟩ | ⟨hsA, _, hmk⟩
          · omega
          · omega
          · have hmn' : m = n + 1 := by omega
            subst hmn' hsA
            exact hms.symm.trans (gluePt_eq_succ n).symm
        rw [hemp]; exact isOpen_empty
  have hdisj : Disjoint L Rset := by
    rw [Set.disjoint_left]
    rintro x ⟨hxL, hxne⟩ ⟨hxR, _⟩
    obtain ⟨m, hmn, r₁, rfl⟩ := mem_iUnion₂.1 hxL
    obtain ⟨k, hkn, r₂, hk⟩ := mem_iUnion₂.1 hxR
    rcases mk_eq_iff.1 hk with ⟨hkm, _⟩ | ⟨_, _, hkm⟩ | ⟨hr2A, _, hkm⟩
    · omega
    · omega
    · have hmn' : m = n := by omega
      have hkn' : k = n + 1 := by omega
      subst hmn' hkn' hr2A
      exact hxne (hk.symm.trans (gluePt_eq_succ m).symm)
  have hcov : L ∪ Rset = ({gluePt n}ᶜ : Set Chain) := by
    ext x
    induction x using Quotient.inductionOn with
    | h p =>
      rcases p with ⟨m, r⟩
      simp only [L, Rset, mem_union, Set.mem_sdiff, mem_iUnion, mem_singleton_iff, mem_compl_iff]
      constructor
      · rintro (⟨_, hne⟩ | ⟨_, hne⟩) <;> exact hne
      · intro hne
        by_cases hm : m ≤ n
        · exact Or.inl ⟨⟨m, hm, r, rfl⟩, hne⟩
        · exact Or.inr ⟨⟨m, by omega, r, rfl⟩, hne⟩
  have hL_nc : ¬IsCompact (closure L) := by
    apply not_isCompact_of_infinite_gluePts
    have hsub : range (fun k : ℕ ↦ n - 1 - (k : ℤ)) ⊆ {m : ℤ | gluePt m ∈ closure L} := by
      rintro _ ⟨k, rfl⟩
      apply subset_closure
      refine ⟨mem_iUnion₂.2 ⟨n - 1 - (k : ℤ), by omega, ptB, rfl⟩, fun h ↦ ?_⟩
      have h1 : n - 1 - (k : ℤ) = n := gluePt_injective h
      omega
    exact (Set.infinite_range_of_injective fun a b hab ↦ by omega).mono hsub
  have hR_nc : ¬IsCompact (closure Rset) := by
    apply not_isCompact_of_infinite_gluePts
    have hsub : range (fun k : ℕ ↦ n + 1 + (k : ℤ)) ⊆ {m : ℤ | gluePt m ∈ closure Rset} := by
      rintro _ ⟨k, rfl⟩
      apply subset_closure
      refine ⟨mem_iUnion₂.2 ⟨n + 1 + (k : ℤ), by omega, ptB, rfl⟩, fun h ↦ ?_⟩
      have h1 : n + 1 + (k : ℤ) = n := gluePt_injective h
      omega
    exact (Set.infinite_range_of_injective fun a b hab ↦ by omega).mono hsub
  exact ⟨L, Rset, hLo, hRo, hdisj, hcov, hL_nc, hR_nc⟩

private theorem isPreconnected_copy (n : ℤ) : IsPreconnected (copy n) := by
  have _ : PreconnectedSpace RS := RigidSquare.preconnectedSpace
  exact isPreconnected_range (continuous_mk n)

private theorem isPreconnected_tail_left (n₀ : ℤ) :
    IsPreconnected (⋃ m < n₀, copy m) := by
  refine isPreconnected_of_forall (gluePt (n₀ - 1)) fun x hx ↦ ?_
  obtain ⟨m, hm, r, rfl⟩ := mem_iUnion₂.1 hx
  have hnat : ∀ d : ℕ, IsPreconnected (⋃ k : ℤ, ⋃ (_ : n₀ - 1 - d ≤ k ∧ k ≤ n₀ - 1), copy k) := by
    intro d
    induction d with
    | zero =>
      have heq : (⋃ k : ℤ, ⋃ (_ : n₀ - 1 - (0 : ℕ) ≤ k ∧ k ≤ n₀ - 1), copy k) = copy (n₀ - 1) := by
        ext z; simp only [Nat.cast_zero, sub_zero, mem_iUnion]
        exact ⟨fun ⟨k, ⟨h1, h2⟩, hk⟩ ↦ (by omega : k = n₀ - 1) ▸ hk,
          fun hz ↦ ⟨n₀ - 1, ⟨le_rfl, le_rfl⟩, hz⟩⟩
      rw [heq]; exact isPreconnected_copy (n₀ - 1)
    | succ d ih =>
      have heq : (⋃ k : ℤ, ⋃ (_ : n₀ - 1 - (d + 1 : ℕ) ≤ k ∧ k ≤ n₀ - 1), copy k) =
          (⋃ k : ℤ, ⋃ (_ : n₀ - 1 - d ≤ k ∧ k ≤ n₀ - 1), copy k) ∪ copy (n₀ - 1 - (d + 1 : ℕ)) := by
        ext z
        simp only [mem_iUnion, mem_union]
        constructor
        · rintro ⟨k, ⟨h1, h2⟩, hk⟩
          by_cases hkd : n₀ - 1 - d ≤ k
          · exact Or.inl ⟨k, ⟨hkd, h2⟩, hk⟩
          · exact Or.inr ((by push_cast at h1 ⊢; omega : k = n₀ - 1 - (d + 1 : ℕ)) ▸ hk)
        · rintro (⟨k, ⟨h1, h2⟩, hk⟩ | hz)
          · exact ⟨k, ⟨by push_cast; omega, h2⟩, hk⟩
          · exact ⟨n₀ - 1 - (d + 1 : ℕ), ⟨le_rfl, by push_cast; omega⟩, hz⟩
      rw [heq]
      refine ih.union (gluePt (n₀ - 1 - (d + 1 : ℕ))) ?_ ⟨ptB, rfl⟩ (isPreconnected_copy _)
      refine mem_iUnion.2 ⟨n₀ - 1 - d, mem_iUnion.2 ⟨⟨le_rfl, by omega⟩, ptA, ?_⟩⟩
      rw [gluePt_eq_succ]
      have : n₀ - 1 - (d + 1 : ℕ) + 1 = n₀ - 1 - d := by push_cast; omega
      rw [this]
  let d : ℕ := (n₀ - 1 - m).toNat
  have hd : n₀ - 1 - (d : ℤ) = m := by dsimp [d]; omega
  refine ⟨⋃ k : ℤ, ⋃ (_ : n₀ - 1 - d ≤ k ∧ k ≤ n₀ - 1), copy k, ?_, ?_, ?_, hnat d⟩
  · rintro z hz
    obtain ⟨k, ⟨_, h2⟩, hk⟩ := mem_iUnion₂.1 hz
    exact mem_iUnion₂.2 ⟨k, by omega, hk⟩
  · exact mem_iUnion.2 ⟨n₀ - 1, mem_iUnion.2 ⟨⟨by omega, le_rfl⟩, ptB, rfl⟩⟩
  · exact mem_iUnion.2 ⟨m, mem_iUnion.2 ⟨⟨hd.le, by omega⟩, r, rfl⟩⟩

private theorem isPreconnected_tail_right (n₀ : ℤ) :
    IsPreconnected (⋃ m > n₀, copy m) := by
  refine isPreconnected_of_forall (gluePt n₀) fun x hx ↦ ?_
  obtain ⟨m, hm, r, rfl⟩ := mem_iUnion₂.1 hx
  have hnat : ∀ d : ℕ, IsPreconnected (⋃ k : ℤ, ⋃ (_ : n₀ + 1 ≤ k ∧ k ≤ n₀ + 1 + d), copy k) := by
    intro d
    induction d with
    | zero =>
      have heq : (⋃ k : ℤ, ⋃ (_ : n₀ + 1 ≤ k ∧ k ≤ n₀ + 1 + (0 : ℕ)), copy k) = copy (n₀ + 1) := by
        ext z; simp only [Nat.cast_zero, add_zero, mem_iUnion]
        exact ⟨fun ⟨k, ⟨h1, h2⟩, hk⟩ ↦ (by omega : k = n₀ + 1) ▸ hk,
          fun hz ↦ ⟨n₀ + 1, ⟨le_rfl, le_rfl⟩, hz⟩⟩
      rw [heq]; exact isPreconnected_copy (n₀ + 1)
    | succ d ih =>
      have heq : (⋃ k : ℤ, ⋃ (_ : n₀ + 1 ≤ k ∧ k ≤ n₀ + 1 + (d + 1 : ℕ)), copy k) =
          (⋃ k : ℤ, ⋃ (_ : n₀ + 1 ≤ k ∧ k ≤ n₀ + 1 + d), copy k) ∪ copy (n₀ + 1 + (d + 1 : ℕ)) := by
        ext z
        simp only [mem_iUnion, mem_union]
        constructor
        · rintro ⟨k, ⟨h1, h2⟩, hk⟩
          by_cases hkd : k ≤ n₀ + 1 + d
          · exact Or.inl ⟨k, ⟨h1, hkd⟩, hk⟩
          · exact Or.inr ((by push_cast at h2 ⊢; omega : k = n₀ + 1 + (d + 1 : ℕ)) ▸ hk)
        · rintro (⟨k, ⟨h1, h2⟩, hk⟩ | hz)
          · exact ⟨k, ⟨h1, by push_cast; omega⟩, hk⟩
          · exact ⟨n₀ + 1 + (d + 1 : ℕ), ⟨by push_cast; omega, le_rfl⟩, hz⟩
      rw [heq]
      refine ih.union (gluePt (n₀ + 1 + d)) ?_ ?_ (isPreconnected_copy _)
      · exact mem_iUnion.2 ⟨n₀ + 1 + d, mem_iUnion.2 ⟨⟨by omega, le_rfl⟩, ptB, rfl⟩⟩
      · refine ⟨ptA, ?_⟩
        rw [gluePt_eq_succ]
        have : n₀ + 1 + (d : ℤ) + 1 = n₀ + 1 + (d + 1 : ℕ) := by push_cast; omega
        rw [this]
  let d : ℕ := (m - (n₀ + 1)).toNat
  have hd : n₀ + 1 + (d : ℤ) = m := by dsimp [d]; omega
  refine ⟨⋃ k : ℤ, ⋃ (_ : n₀ + 1 ≤ k ∧ k ≤ n₀ + 1 + d), copy k, ?_, ?_, ?_, hnat d⟩
  · rintro z hz
    obtain ⟨k, ⟨h1, _⟩, hk⟩ := mem_iUnion₂.1 hz
    exact mem_iUnion₂.2 ⟨k, by omega, hk⟩
  · exact mem_iUnion.2 ⟨n₀ + 1, mem_iUnion.2 ⟨⟨le_rfl, by omega⟩, ptA, (gluePt_eq_succ n₀).symm⟩⟩
  · exact mem_iUnion.2 ⟨m, mem_iUnion.2 ⟨⟨by omega, hd.ge⟩, r, rfl⟩⟩

/-- No point outside `glueSet` satisfies `IsBiNoncompactCut`. -/
private theorem not_isBiNoncompactCut_of_notMem {z : Chain} (hz : z ∉ glueSet) :
    ¬IsBiNoncompactCut z := by
  have hex : ∃ n₀ : ℤ, z ∈ openCopy n₀ := by
    by_contra hall; push Not at hall
    exact hz ((mem_glueSet_iff_not_openCopy z).2 hall)
  obtain ⟨n₀, r₀, hr₀ab, rfl⟩ := hex
  have hr₀A : r₀ ≠ ptA := fun h ↦ hr₀ab (Or.inl h)
  have hr₀B : r₀ ≠ ptB := fun h ↦ hr₀ab (Or.inr h)
  obtain ⟨S, hSconn, hSA, hSB, hr₀S⟩ := exists_preconnected_pair_avoiding r₀ hr₀A hr₀B
  rintro ⟨U, V, hUo, hVo, hdisj, hcov, hUc, hVc⟩
  let CL : Set Chain := ⋃ m < n₀, copy m
  let CR : Set Chain := ⋃ m > n₀, copy m
  let CM : Set Chain := mk n₀ '' S
  have hCMconn : IsPreconnected CM := hSconn.image (mk n₀) (continuous_mk n₀).continuousOn
  have hCconn : IsPreconnected ((CL ∪ CM) ∪ CR) := by
    have h1 : IsPreconnected (CL ∪ CM) :=
      (isPreconnected_tail_left n₀).union (mk n₀ ptA)
        (mem_iUnion₂.2 ⟨n₀ - 1, by omega, ptB, by
          change gluePt (n₀ - 1) = mk n₀ ptA
          rw [gluePt_eq_succ]
          have : n₀ - 1 + 1 = n₀ := by omega
          rw [this]⟩)
        ⟨ptA, hSA, rfl⟩ hCMconn
    exact h1.union (mk n₀ ptB) (Or.inr ⟨ptB, hSB, rfl⟩)
      (mem_iUnion₂.2 ⟨n₀ + 1, by omega, ptA, (gluePt_eq_succ n₀).symm⟩)
      (isPreconnected_tail_right n₀)
  have hCsub : (CL ∪ CM) ∪ CR ⊆ ({mk n₀ r₀}ᶜ : Set Chain) := by
    rintro w ((hw | hw) | hw) rfl
    · obtain ⟨m, hm, s, hms⟩ := mem_iUnion₂.1 hw
      rcases mk_eq_iff.1 hms with ⟨hmn, _⟩ | ⟨_, hr0A', _⟩ | ⟨_, hr0B', _⟩
      · omega
      · exact hr₀A hr0A'
      · exact hr₀B hr0B'
    · obtain ⟨s, hsS, hms⟩ := hw
      exact hr₀S ((mk_injective n₀ hms) ▸ hsS)
    · obtain ⟨m, hm, s, hms⟩ := mem_iUnion₂.1 hw
      rcases mk_eq_iff.1 hms with ⟨hmn, _⟩ | ⟨_, hr0A', _⟩ | ⟨_, hr0B', _⟩
      · omega
      · exact hr₀A hr0A'
      · exact hr₀B hr0B'
  have hC_sub_U_or_V : ((CL ∪ CM) ∪ CR) ⊆ U ∨ ((CL ∪ CM) ∪ CR) ⊆ V := by
    by_contra hnot
    push Not at hnot
    obtain ⟨a, haC, haU⟩ := not_subset.1 hnot.1
    obtain ⟨b, hbC, hbV⟩ := not_subset.1 hnot.2
    have haV : a ∈ V := (hcov.symm ▸ hCsub haC).resolve_left haU
    have hbU : b ∈ U := (hcov.symm ▸ hCsub hbC).resolve_right hbV
    obtain ⟨c, _, hcU, hcV⟩ := hCconn U V hUo hVo (hCsub.trans hcov.symm.subset)
      ⟨b, hbC, hbU⟩ ⟨a, haC, haV⟩
    exact Set.disjoint_left.1 hdisj hcU hcV
  have hcompl_sub : ∀ x : Chain, x ∉ (CL ∪ CM) ∪ CR → x ∈ copy n₀ := fun x hx ↦ by
    induction x using Quotient.inductionOn with
    | h p =>
      rcases p with ⟨m, r⟩
      rcases lt_trichotomy m n₀ with hlt | rfl | hgt
      · exact (hx (Or.inl (Or.inl (mem_iUnion₂.2 ⟨m, hlt, r, rfl⟩)))).elim
      · exact ⟨r, rfl⟩
      · exact (hx (Or.inr (mem_iUnion₂.2 ⟨m, hgt, r, rfl⟩))).elim
  rcases hC_sub_U_or_V with hCU | hCV
  · have hVsub : V ⊆ copy n₀ := fun x hxV ↦
      hcompl_sub x fun hxC ↦ Set.disjoint_left.1 hdisj (hCU hxC) hxV
    exact hVc ((isCompact_copy n₀).of_isClosed_subset isClosed_closure
      (closure_minimal hVsub (isClosed_copy n₀)))
  · have hUsub : U ⊆ copy n₀ := fun x hxU ↦
      hcompl_sub x fun hxC ↦ Set.disjoint_left.1 hdisj hxU (hCV hxC)
    exact hUc ((isCompact_copy n₀).of_isClosed_subset isClosed_closure
      (closure_minimal hUsub (isClosed_copy n₀)))

private theorem homeo_preserves_glueSet (h : Chain ≃ₜ Chain) : h '' glueSet = glueSet := by
  ext z
  constructor
  · rintro ⟨w, ⟨n, rfl⟩, rfl⟩
    by_contra hnot
    exact not_isBiNoncompactCut_of_notMem hnot ((isBiNoncompactCut_map h (gluePt n)).2
      (isBiNoncompactCut_gluePt n))
  · rintro ⟨n, rfl⟩
    refine ⟨h.symm (gluePt n), ?_, h.apply_symm_apply _⟩
    by_contra hnot
    have hcut : IsBiNoncompactCut (h (h.symm (gluePt n))) := by
      rw [h.apply_symm_apply]; exact isBiNoncompactCut_gluePt n
    exact not_isBiNoncompactCut_of_notMem hnot ((isBiNoncompactCut_map h _).1 hcut)

/-! ### 6. Every autohomeomorphism of `Chain` is a shift -/

private theorem openCopy_nonempty (n : ℤ) : (openCopy n).Nonempty := by
  obtain ⟨x₀, hx₀A, hx₀B⟩ := exists_ne_two_unitInterval baseA.1 baseB.1
  refine ⟨mk n (RigidAttachment.baseIncl (x₀, 0)), RigidAttachment.baseIncl (x₀, 0), ?_, rfl⟩
  rintro (h | h)
  · exact hx₀A (congrArg (fun w : RS ↦ w.val.1.1) h)
  · exact hx₀B (congrArg (fun w : RS ↦ w.val.1.1) h)

private theorem isPreconnected_openCopy (n : ℤ) : IsPreconnected (openCopy n) :=
  isPreconnected_compl_pair_RS.image (mk n) (continuous_mk n).continuousOn

private theorem closure_openCopy (n : ℤ) : closure (openCopy n) = copy n := by
  apply Subset.antisymm
  · exact closure_minimal (image_subset_range _ _) (isClosed_copy n)
  · rintro _ ⟨r, rfl⟩
    have hr : r ∈ closure ({ptA, ptB}ᶜ : Set RS) := dense_compl_pair_RS r
    exact image_closure_subset_closure_image (continuous_mk n) ⟨r, hr, rfl⟩

/-- Every autohomeomorphism of `Chain` equals `shift k` for some `k : ℤ`. -/
theorem eq_shift (h : Chain ≃ₜ Chain) : ∃ k : ℤ, h = shift k := by
  have hcompl : ∀ k : Chain ≃ₜ Chain, k '' glueSetᶜ = glueSetᶜ := fun k ↦ by
    rw [Set.image_compl_eq k.bijective, homeo_preserves_glueSet k]
  have hmaps_ex : ∀ (k : Chain ≃ₜ Chain) (n : ℤ), ∃ m : ℤ, k '' openCopy n ⊆ openCopy m := by
    intro k n
    obtain ⟨x, hx⟩ := openCopy_nonempty n
    have hkx : k x ∉ glueSet := by
      have : x ∈ glueSetᶜ := fun hmem ↦ (mem_glueSet_iff_not_openCopy x).1 hmem n hx
      have hmem : k x ∈ glueSetᶜ := (hcompl k) ▸ ⟨x, this, rfl⟩
      exact hmem
    have hex : ∃ m : ℤ, k x ∈ openCopy m := by
      by_contra hall; push Not at hall
      exact hkx ((mem_glueSet_iff_not_openCopy (k x)).2 hall)
    obtain ⟨m, hkm⟩ := hex
    refine ⟨m, ?_⟩
    have hconn : IsPreconnected (k '' openCopy n) :=
      (isPreconnected_openCopy n).image k k.continuous.continuousOn
    let U := openCopy m
    let V := ⋃ j ≠ m, openCopy j
    have hUo : IsOpen U := isOpen_openCopy m
    have hVo : IsOpen V := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ isOpen_openCopy j
    have hcov : k '' openCopy n ⊆ U ∪ V := by
      rintro y ⟨w, hw, rfl⟩
      have hkw : k w ∉ glueSet := by
        have : w ∈ glueSetᶜ := fun hmem ↦ (mem_glueSet_iff_not_openCopy w).1 hmem n hw
        have hmem : k w ∈ glueSetᶜ := (hcompl k) ▸ ⟨w, this, rfl⟩
        exact hmem
      have hex' : ∃ j : ℤ, k w ∈ openCopy j := by
        by_contra hall; push Not at hall
        exact hkw ((mem_glueSet_iff_not_openCopy (k w)).2 hall)
      obtain ⟨j, hj⟩ := hex'
      by_cases hjm : j = m
      · exact Or.inl (show k w ∈ openCopy m from hjm ▸ hj)
      · exact Or.inr (mem_iUnion₂.2 ⟨j, hjm, hj⟩)
    intro y hy
    by_contra hyU
    have hyV : y ∈ V := (hcov hy).resolve_left hyU
    obtain ⟨z, _, hzU, hzV⟩ := hconn U V hUo hVo hcov ⟨k x, ⟨x, hx, rfl⟩, hkm⟩ ⟨y, hy, hyV⟩
    obtain ⟨j, hjm, hzj⟩ := mem_iUnion₂.1 hzV
    exact Set.disjoint_left.1 (openCopy_disjoint hjm) hzj hzU
  choose perm hperm using hmaps_ex h
  choose invPerm hinvPerm using hmaps_ex h.symm
  have hperm_eq : ∀ n : ℤ, h '' openCopy n = openCopy (perm n) := fun n ↦ by
    apply Subset.antisymm (hperm n)
    have hτn : invPerm (perm n) = n := by
      obtain ⟨x, hx⟩ := openCopy_nonempty n
      have hx1 : h.symm (h x) ∈ openCopy (invPerm (perm n)) :=
        hinvPerm (perm n) ⟨h x, hperm n ⟨x, hx, rfl⟩, rfl⟩
      rw [h.symm_apply_apply] at hx1
      by_contra hne
      exact Set.disjoint_left.1 (openCopy_disjoint hne) hx1 hx
    intro y hy
    have hsy : h.symm y ∈ openCopy n := hτn ▸ hinvPerm (perm n) ⟨y, hy, rfl⟩
    exact ⟨h.symm y, hsy, h.apply_symm_apply y⟩
  have hcopy_eq : ∀ n : ℤ, h '' copy n = copy (perm n) := fun n ↦ by
    rw [← closure_openCopy n, ← closure_openCopy (perm n), ← hperm_eq n, h.image_closure]
  have hfix_copy : ∀ (n : ℤ) (r : RS), h (mk n r) = mk (perm n) r := fun n ↦ by
    have hL : ∀ r : RS, ∃ r' : RS, h (mk n r) = mk (perm n) r' := fun r ↦ by
      have : h (mk n r) ∈ copy (perm n) := (hcopy_eq n) ▸ ⟨mk n r, ⟨r, rfl⟩, rfl⟩
      obtain ⟨r', hr'⟩ := this
      exact ⟨r', hr'.symm⟩
    have hR : ∀ r : RS, ∃ r' : RS, h.symm (mk (perm n) r) = mk n r' := fun r ↦ by
      have : mk (perm n) r ∈ h '' copy n := (hcopy_eq n).symm ▸ ⟨r, rfl⟩
      obtain ⟨z, ⟨r', rfl⟩, hz⟩ := this
      exact ⟨r', by rw [← hz, h.symm_apply_apply]⟩
    choose f hf using hL
    choose g hg using hR
    have hfg : LeftInverse g f := fun r ↦
      mk_injective n (by rw [← hg, ← hf, h.symm_apply_apply])
    have hgf : RightInverse g f := fun r ↦
      mk_injective (perm n) (by rw [← hf, ← hg, h.apply_symm_apply])
    have hfcont : Continuous f := (isClosedEmbedding_mk (perm n)).isInducing.continuous_iff.2
      (by convert h.continuous.comp (continuous_mk n) using 1; funext r; exact (hf r).symm)
    have hgcont : Continuous g := (isClosedEmbedding_mk n).isInducing.continuous_iff.2
      (by
        convert h.symm.continuous.comp (continuous_mk (perm n)) using 1
        funext r
        exact (hg r).symm)
    let hn : RS ≃ₜ RS := ⟨⟨f, g, hfg, hgf⟩, hfcont, hgcont⟩
    have hnid : hn = Homeomorph.refl RS := RigidSquare.rigidSpace.out hn
    intro r
    have hfr : f r = r := congrArg (fun e : RS ≃ₜ RS ↦ e r) hnid
    rw [hf r, hfr]
  have hsucc : ∀ n : ℤ, perm (n + 1) = perm n + 1 := fun n ↦ by
    have h1 : h (mk n ptB) = h (mk (n + 1) ptA) := congrArg h (gluePt_eq_succ n)
    rw [hfix_copy n ptB, hfix_copy (n + 1) ptA] at h1
    rcases mk_eq_iff.1 h1 with ⟨_, hBA⟩ | ⟨_, _, h2⟩ | ⟨hBA, _, _⟩
    · exact absurd hBA.symm ptA_ne_ptB
    · exact h2
    · exact absurd hBA.symm ptA_ne_ptB
  let k : ℤ := perm 0
  have hnat : ∀ m : ℕ, perm (m : ℤ) = (m : ℤ) + k := by
    intro m
    induction m with
    | zero => simp [k]
    | succ m ih =>
      have := hsucc (m : ℤ)
      push_cast at this ⊢
      omega
  have hneg : ∀ m : ℕ, perm (-(m : ℤ)) = -(m : ℤ) + k := by
    intro m
    induction m with
    | zero => simp [k]
    | succ m ih =>
      have := hsucc (-(m + 1 : ℤ))
      have heq : -(m + 1 : ℤ) + 1 = -(m : ℤ) := by omega
      rw [heq] at this
      push_cast at this ⊢
      omega
  have hperm_all : ∀ n : ℤ, perm n = n + k := fun n ↦ by
    cases n with
    | ofNat m => exact hnat m
    | negSucc m =>
      have h1 := hneg (m + 1)
      change perm (-((m + 1 : ℕ) : ℤ)) = -((m + 1 : ℕ) : ℤ) + k at h1
      simpa [Int.negSucc_eq] using h1
  refine ⟨k, ?_⟩
  ext x
  induction x using Quotient.inductionOn with
  | h p =>
    rcases p with ⟨n, r⟩
    change h (mk n r) = mk (n + k) r
    rw [hfix_copy n r, hperm_all n]

/-- `Chain` has a countable homeomorphism group. -/
theorem countableHomeo : CountableHomeomorphismGroup Chain :=
  ⟨Function.Surjective.countable (f := shift) fun h ↦ by
    obtain ⟨k, rfl⟩ := eq_shift h
    exact ⟨k, rfl⟩⟩

end RigidSquareChain

/-- TBE-OP-5109 holds: `RigidSquareChain.Chain` is a Hausdorff ($T_2$, hence $T_0$) space whose
homeomorphism group is isomorphic to `(ℤ, +)`, hence countably infinite. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x096NotFiniteHomeomorphismGroupAndCountableHomeH6EBDB2 :=
  ⟨RigidSquareChain.Chain, inferInstance,
    RigidSquareChain.countableHomeo,
    RigidSquareChain.not_finiteHomeo,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5109
