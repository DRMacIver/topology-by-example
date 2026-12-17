/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.CpTheoryAndFunctionSpacesPart02
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer049
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer061
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer062
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblemsPart02
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Theorems.Consolidated.GeneralLayer032
import TopologyByExample.Theorems.Consolidated.TbeOp0442
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin012

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer064`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: DimIndexed.lean
section _Consolidated_001

/-!
# Stability for indexed systems of closed sets

For the reduction from `m + 1` to `m`, a nonempty family can be enumerated and padded
with empty sets. Conversely, in a pairwise disjoint indexed family only the empty set
can occur at several indices. Passing to the range therefore permits an expansion
to be assigned to a single representative of each member.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.CoverTests

variable {X : Type} [TopologicalSpace X] {m : ℕ}

private theorem systems_of_indexed (hm : 2 ≤ m)
    (h : ∀ k : ℕ → ℕ, (∀ n, 2 ≤ k n ∧ k n ≤ m) → ExpandsIndexed k X) :
    ExpandsSystems (· = univ) m X := by
  classical
  intro Φ hΦ hactive
  have hne (n : ℕ) : (Φ n).Nonempty :=
    show n ∈ {j | (Φ j).Nonempty} from hactive.symm ▸ mem_univ n
  choose base hbase using hne
  have (n : ℕ) : Finite (Φ n) := (hΦ n).2.2.1.to_subtype
  let N (n : ℕ) := (Φ n).ncard
  let k (n : ℕ) := max 2 (N n)
  let e (n : ℕ) : Φ n ≃ Fin (N n) := Finite.equivFin _
  let label (n : ℕ) (i : Fin (k n)) : Φ n :=
    if hi : i.val < N n then (e n).symm ⟨i.val, hi⟩ else ⟨base n, hbase n⟩
  let F (n : ℕ) (i : Fin (k n)) : Set X :=
    if i.val < N n then (label n i).val else ∅
  have hlabel (n : ℕ) (G : Φ n) : ∃ i, label n i = G ∧ F n i = G.val := by
    let j := e n G
    let i : Fin (k n) := ⟨j.val, j.isLt.trans_le (le_max_right 2 (N n))⟩
    have hi : i.val < N n := j.isLt
    have he : (⟨i.val, hi⟩ : Fin (N n)) = e n G := rfl
    refine ⟨i, ?_, ?_⟩
    · simp [label, hi, he]
    · simp [F, label, hi, he]
  have hcl (n : ℕ) (i : Fin (k n)) : IsClosed (F n i) := by
    by_cases hi : i.val < N n
    · simpa [F, hi] using (hΦ n).1 _ (label n i).property
    · simp [F, hi]
  have hdis (n : ℕ) : Pairwise fun i j ↦ Disjoint (F n i) (F n j) := by
    intro i j hij
    by_cases hi : i.val < N n
    · by_cases hj : j.val < N n
      · have hn : (label n i).val ≠ (label n j).val := by
          intro he
          have hl : label n i = label n j := Subtype.ext he
          have he' : (⟨i.val, hi⟩ : Fin (N n)) = ⟨j.val, hj⟩ :=
            (e n).symm.injective (by simpa [label, hi, hj] using hl)
          exact hij (Fin.ext (congrArg (fun a : Fin (N n) ↦ a.val) he'))
        have h' : Disjoint (label n i).val (label n j).val :=
          (hΦ n).2.1 (label n i).property (label n j).property hn
        simpa [F, hi, hj] using h'
      · simp [F, hj]
    · simp [F, hi]
  obtain ⟨O, ho, hd, hc⟩ := h k (fun n ↦ ⟨le_max_left _ _, max_le hm (hΦ n).2.2.2⟩)
    F hcl hdis
  let V (n : ℕ) (G : Set X) := ⋃ i, ⋃ _ : (label n i).val = G, O n i
  refine ⟨V, fun n ↦ ⟨?_, ?_⟩, eq_univ_of_forall fun x ↦ ?_⟩
  · intro G hG
    refine ⟨isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ (ho n i).1, ?_⟩
    obtain ⟨i, hi, he⟩ := hlabel n ⟨G, hG⟩
    intro x hx
    exact mem_iUnion₂.mpr ⟨i, congrArg Subtype.val hi, (ho n i).2 (he.symm ▸ hx)⟩
  · intro G _ H _ hGH
    refine disjoint_left.mpr fun x hxG hxH ↦ ?_
    obtain ⟨i, rfl, hi⟩ := mem_iUnion₂.mp hxG
    obtain ⟨j, rfl, hj⟩ := mem_iUnion₂.mp hxH
    exact disjoint_left.mp (hd n (fun he ↦ hGH (congrArg (fun i ↦ (label n i).val) he)))
      hi hj
  · obtain ⟨n, i, hi⟩ := hc x
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨_, (label n i).property,
      mem_iUnion₂.mpr ⟨i, rfl, hi⟩⟩⟩

private theorem indexed_of_systems (h : ExpandsSystems (· = univ) m X)
    (k : ℕ → ℕ) (hk : ∀ n, 2 ≤ k n ∧ k n ≤ m) : ExpandsIndexed k X := by
  classical
  intro F hF hdF
  let Φ (n : ℕ) := range (F n)
  have hΦ (n : ℕ) : (∀ G ∈ Φ n, IsClosed G) ∧ (Φ n).PairwiseDisjoint id ∧
      (Φ n).Finite ∧ (Φ n).ncard ≤ m := by
    refine ⟨?_, ?_, finite_range _, ?_⟩
    · rintro _ ⟨i, rfl⟩
      exact hF n i
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
      exact hdF n (fun he ↦ hij (congrArg (F n) he))
    · have hcard : (Φ n).ncard ≤ k n := by
        simpa only [Φ, Nat.card_coe_set_eq, Nat.card_fin] using Finite.card_range_le (F n)
      exact hcard.trans (hk n).2
  have hne : {n | (Φ n).Nonempty} = univ := by
    refine eq_univ_of_forall fun n ↦ ?_
    let i : Fin (k n) := ⟨0, by have := (hk n).1; omega⟩
    exact ⟨F n i, mem_range_self i⟩
  obtain ⟨O, hO, hc⟩ := h Φ hΦ hne
  have hex (n : ℕ) (G : Φ n) : ∃ i, F n i = G.val := G.property
  choose r hr using hex
  let p (n : ℕ) (i : Fin (k n)) := r n ⟨F n i, mem_range_self i⟩
  have hp (n : ℕ) (i : Fin (k n)) : F n (p n i) = F n i :=
    hr n ⟨F n i, mem_range_self i⟩
  have hpp (n : ℕ) (i : Fin (k n)) : p n (p n i) = p n i :=
    congrArg (r n) (Subtype.ext (hp n i))
  let V (n : ℕ) (i : Fin (k n)) := if i = p n i then O n (F n i) else ∅
  have hyes (n : ℕ) (i : Fin (k n)) (hi : i = p n i) : V n i = O n (F n i) :=
    ite_eq_left hi
  have hno (n : ℕ) (i : Fin (k n)) (hi : i ≠ p n i) : V n i = ∅ :=
    ite_eq_right hi
  refine ⟨V, fun n i ↦ ?_, fun n i j hij ↦ ?_, fun x ↦ ?_⟩
  · by_cases hi : i = p n i
    · rw [hyes n i hi]
      exact (hO n).1 _ (mem_range_self i)
    · have hems : F n i = ∅ := by
        have hdis : Disjoint (F n i) (F n (p n i)) := hdF n hi
        rwa [hp, disjoint_self] at hdis
      rw [hno n i hi, hems]
      exact ⟨isOpen_empty, subset_rfl⟩
  · by_cases hi : i = p n i
    · by_cases hj : j = p n j
      · have hn : F n i ≠ F n j := by
          intro he
          have h' : p n i = p n j := congrArg (r n) (Subtype.ext he)
          exact hij (hi.trans (h'.trans hj.symm))
        change Disjoint (V n i) (V n j)
        rw [hyes n i hi, hyes n j hj]
        exact (hO n).2 (mem_range_self i) (mem_range_self j) hn
      · change Disjoint (V n i) (V n j)
        rw [hno n j hj]
        exact disjoint_empty _
    · change Disjoint (V n i) (V n j)
      rw [hno n i hi]
      exact empty_disjoint _
  · obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ n, ⋃ G ∈ Φ n, O n G)
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_iUnion₂.mp hn
    refine ⟨n, p n i, ?_⟩
    rwa [hyes n (p n i) (hpp n i).symm, hp]

/-- For normal spaces, expansion of every indexed sequence with row sizes between two and
`m` implies expansion with row sizes between two and `m + 1`. -/
theorem indexed_stability [NormalSpace X] (hm : 2 ≤ m)
    (h : ∀ k : ℕ → ℕ, (∀ n, 2 ≤ k n ∧ k n ≤ m) → ExpandsIndexed k X) :
    ∀ k : ℕ → ℕ, (∀ n, 2 ≤ k n ∧ k n ≤ m + 1) → ExpandsIndexed k X :=
  indexed_of_systems (expandsSystems_succ hm (systems_of_indexed hm h))

end TopologyByExample.OpenProblems.CoverTests

end

end _Consolidated_001

-- Source: ScottBool/Real.lean
section _Consolidated_002

/-!
# The regular open algebra of the real line is isomorphic to a square

Let `C = RegOpen ℝ` be the complete Boolean algebra of regular open subsets of `ℝ` and
`H = (-∞, 0)`. This file shows:

* `regOpenRealOrderIso`: `C` is order isomorphic to `Iic H × Iic H`. The Boolean decomposition
  `W ↦ (W ⊓ H, W ⊓ Hᶜ)` identifies `C` with `Iic H × Iic Hᶜ`, where `Hᶜ = (0, ∞)` in `C`, and
  the reflection `x ↦ -x` of `ℝ` identifies `Iic Hᶜ` with `Iic H`.
* `hasCountableVanishingBase_iic`: the complete Boolean algebra `Iic H` has the countable
  vanishing-base property of Xi, Shen and Zhao, with the open intervals with rational endpoints
  inside `H` as the order-dense sequence and their initial subintervals as vanishing sequences.

Xi, Shen and Zhao (arXiv:2608.00408, preprint, Propositions 3.2 and 3.9) prove the
vanishing-base property for `C` itself and identify `C` with `C × C` by identifying the regular
open algebra of a half-line with its algebra of regular open subsets of `ℝ` contained in that
half-line (their Lemma 3.8) and using a homeomorphism of each half-line with `ℝ`. The route here
works with the relative algebra `Iic H` instead, so neither Lemma 3.8 nor that homeomorphism is
needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.RegOpen

/-- A nonempty open interval as a regular open subset of `ℝ`. -/
def ioo {r s : ℝ} (h : r < s) : RegOpen ℝ :=
  ⟨Ioo r s, by rw [closure_Ioo h.ne, interior_Icc]⟩

@[simp] theorem ioo_val {r s : ℝ} (h : r < s) : (ioo h).val = Ioo r s := rfl

/-- The open half-line `(-∞, 0)` as a regular open subset of `ℝ`. -/
def negHalf : RegOpen ℝ :=
  ⟨Iio 0, by rw [closure_Iio, interior_Iic]⟩

@[simp] theorem negHalf_val : negHalf.val = Iio (0 : ℝ) := rfl

theorem compl_negHalf_val : negHalfᶜ.val = Ioi (0 : ℝ) := by
  rw [val_compl, negHalf_val, compl_Iio, interior_Ici]

/-- Preimages under a self-homeomorphism of a regular open set are regular open. -/
theorem preimage_regular {X : Type*} [TopologicalSpace X] (h : X ≃ₜ X) (U : RegOpen X) :
    interior (closure (h ⁻¹' U.val)) = h ⁻¹' U.val := by
  rw [← h.preimage_closure, ← h.preimage_interior, U.property]

/-- The reflection `x ↦ -x` acting on regular open subsets of `ℝ`. -/
def reflect : RegOpen ℝ ≃o RegOpen ℝ where
  toFun U := ⟨Neg.neg ⁻¹' U.val, preimage_regular (Homeomorph.neg ℝ) U⟩
  invFun U := ⟨Neg.neg ⁻¹' U.val, preimage_regular (Homeomorph.neg ℝ) U⟩
  left_inv U := ext (by ext x; simp)
  right_inv U := ext (by ext x; simp)
  map_rel_iff' {U V} := by
    change Neg.neg ⁻¹' U.val ⊆ Neg.neg ⁻¹' V.val ↔ U.val ⊆ V.val
    refine ⟨fun h x hx ↦ ?_, fun h ↦ preimage_mono h⟩
    have : -x ∈ Neg.neg ⁻¹' U.val := by simpa using hx
    simpa using h this

theorem reflect_compl_negHalf : reflect negHalfᶜ = negHalf := by
  refine ext ?_
  change Neg.neg ⁻¹' negHalfᶜ.val = Iio 0
  rw [compl_negHalf_val]
  ext x; simp

end TopologyByExample.RegOpen

namespace TopologyByExample.OpenProblems.Solutions.ScottBool

open RegOpen TopologyByExample.OpenProblems

/-- The regular open algebra of `ℝ` is order isomorphic to the square of its relative algebra
below `(-∞, 0)`. -/
def regOpenRealOrderIso : RegOpen ℝ ≃o Iic negHalf × Iic negHalf :=
  (iicProdIicCompl negHalf).trans <| OrderIso.prodCongr (OrderIso.refl _) <|
    (reflect.Iic negHalfᶜ).trans (Set.orderIsoOfEq _ _ (by rw [reflect_compl_negHalf]))

/-- The rational intervals inside `(-∞, 0)`. -/
def ratIntervals : Set (ℚ × ℚ) := {q | q.fst < q.snd ∧ q.snd ≤ 0}

theorem ratIntervals_countable : ratIntervals.Countable := Set.to_countable _

theorem ratIntervals_nonempty : ratIntervals.Nonempty := ⟨(-1, 0), by norm_num [ratIntervals]⟩

/-- An element of `Iic negHalf` is `⊥` exactly when it is empty as a set. -/
theorem iic_eq_bot_iff {b : Iic negHalf} : b = ⊥ ↔ (b : RegOpen ℝ).val = ∅ := by
  constructor
  · rintro rfl; rfl
  · intro h; exact Subtype.ext (ext h)

/-- **Xi–Shen–Zhao, Proposition 3.2**, for the relative algebra `Iic (-∞, 0)` of the regular open
algebra of `ℝ`: it has the countable vanishing-base property. -/
theorem hasCountableVanishingBase_iic : HasCountableVanishingBase (Iic negHalf) := by
  obtain ⟨f, hf⟩ := ratIntervals_countable.exists_eq_range ratIntervals_nonempty
  have hmem : ∀ n, f n ∈ ratIntervals := fun n ↦ hf ▸ mem_range_self n
  have hlt : ∀ n, ((f n).fst : ℝ) < (f n).snd := fun n ↦ by exact_mod_cast (hmem n).1
  have hle0 : ∀ n, ((f n).snd : ℝ) ≤ 0 := fun n ↦ by exact_mod_cast (hmem n).2
  -- the interval `(r, s)` attached to `n`, inside `(-∞, 0)`
  let g : ℕ → Iic negHalf := fun n ↦ ⟨ioo (hlt n), fun x hx ↦ by
    change x < 0; exact lt_of_lt_of_le hx.2 (hle0 n)⟩
  -- the lengths `δ / (j + 2)` of the vanishing subintervals
  have hδ : ∀ n (j : ℕ), (0 : ℝ) < ((f n).snd - (f n).fst) / (j + 2) := fun n j ↦
    div_pos (sub_pos.2 (hlt n)) (by positivity)
  have hδle : ∀ n (j : ℕ), ((f n).snd - (f n).fst : ℝ) / (j + 2) ≤ (f n).snd - (f n).fst :=
    fun n j ↦ div_le_self (sub_pos.2 (hlt n)).le (by linarith [(j.cast_nonneg : (0 : ℝ) ≤ j)])
  let a : ℕ → ℕ → Iic negHalf := fun n j ↦
    ⟨ioo (lt_add_of_pos_right ((f n).fst : ℝ) (hδ n j)), fun x hx ↦ by
      change x < 0
      have := hx.2
      linarith [hle0 n, hδle n j]⟩
  refine ⟨g, fun n h ↦ ?_, fun b hb ↦ ?_, fun n ↦ ⟨a n, ?_, fun j h ↦ ?_, fun j ↦ ?_, ?_⟩⟩
  · -- `g n ≠ ⊥`
    rw [iic_eq_bot_iff] at h
    exact (nonempty_Ioo.2 (hlt n)).ne_empty h
  · -- order density
    rw [Ne, iic_eq_bot_iff, ← ne_eq, ne_empty_iff_nonempty] at hb
    obtain ⟨x, hx⟩ := hb
    have hx0 : x < 0 := b.property hx
    obtain ⟨l, u, ⟨hlx, hxu⟩, hsub⟩ := (mem_nhds_iff_exists_Ioo_subset.1
      ((b : RegOpen ℝ).isOpen.mem_nhds hx))
    obtain ⟨r, hlr, hrx⟩ := exists_rat_btwn hlx
    obtain ⟨s, hxs, hsu⟩ := exists_rat_btwn (lt_min hxu hx0)
    have hrs : (r, s) ∈ ratIntervals :=
      ⟨by exact_mod_cast hrx.trans hxs, by exact_mod_cast (hsu.trans_le (min_le_right _ _)).le⟩
    rw [hf] at hrs
    obtain ⟨n, hn⟩ := hrs
    refine ⟨n, fun y hy ↦ hsub ⟨?_, ?_⟩⟩
    · have : (r : ℝ) < y := by have := hy.1; rw [hn] at this; exact this
      exact hlr.trans this
    · have : y < (s : ℝ) := by have := hy.2; rw [hn] at this; exact this
      exact this.trans (hsu.trans_le (min_le_left _ _))
  · -- antitone
    intro i j hij x hx
    refine ⟨hx.1, hx.2.trans_le (add_le_add_right ?_ _)⟩
    exact div_le_div_of_nonneg_left (sub_pos.2 (hlt n)).le (by positivity)
      (by exact_mod_cast Nat.add_le_add_right hij 2)
  · -- nonzero
    rw [iic_eq_bot_iff] at h
    exact (nonempty_Ioo.2 (lt_add_of_pos_right _ (hδ n j))).ne_empty h
  · -- below `g n`
    intro x hx
    exact ⟨hx.1, hx.2.trans_le (by linarith [hδle n j])⟩
  · -- the meet is `⊥`
    refine le_antisymm ?_ bot_le
    set c := ⨅ j, a n j
    have hc : ∀ j, (c : RegOpen ℝ).val ⊆ Ioo ((f n).fst : ℝ) ((f n).fst + _) := fun j ↦
      iInf_le (a n) j
    refine le_of_eq (iic_eq_bot_iff.2 (eq_empty_of_forall_notMem fun x hx ↦ ?_))
    have hrx : ((f n).fst : ℝ) < x := (hc 0 hx).1
    obtain ⟨j, hj⟩ := exists_nat_gt (((f n).snd - (f n).fst) / (x - (f n).fst))
    have hpos : (0 : ℝ) < x - (f n).fst := sub_pos.2 hrx
    have h1 := (hc j hx).2
    have h2 : ((f n).snd - (f n).fst : ℝ) / (j + 2) < x - (f n).fst := by
      rw [div_lt_iff₀ (by positivity)]
      rw [div_lt_iff₀ hpos] at hj
      nlinarith
    linarith

/-- The regular open algebra of `ℝ` satisfies the catalogue's definition of a complete Boolean
lattice. -/
theorem isCompleteBooleanLattice_regOpenReal :
    SpmAndArxivSurveys.IsCompleteBooleanLattice (RegOpen ℝ) :=
  ⟨fun a b c ↦ inf_sup_left a b c, fun a ↦ ⟨aᶜ, inf_compl_self a, sup_compl_eq_top⟩⟩

/-- No topology on the regular open algebra of `ℝ` satisfying the catalogue's definition of the
Scott topology is sober (Xi–Shen–Zhao, Theorem 3.10). -/
theorem not_isSoberSpace_regOpenReal {t : TopologicalSpace (RegOpen ℝ)}
    (ht : SpmAndArxivSurveys.IsScottTopology t) : ¬ @IsSoberSpace (RegOpen ℝ) t :=
  not_isSoberSpace_of_orderIso hasCountableVanishingBase_iic regOpenRealOrderIso ht

end TopologyByExample.OpenProblems.Solutions.ScottBool

end
end

end _Consolidated_002

-- Source: TbeOp0226.lean
section _Consolidated_003

/-!
# A function space with no dense subspace of countable functional tightness

For the countable-support subspace X of the Cantor cube of weight ω₁, take any dense
D in Cₚ(X). Evaluation at the full-cube point constructed in the preceding module agrees on
each countable subset of D with evaluation on X, since its functions depend on a common
countable initial segment. It is discontinuous on D by the finite tests. This disproves
TBE-OP-3529. Countable tightness implies countable functional tightness, giving the negative
answers to the duplicate ordinary-tightness questions TBE-OP-0226 and TBE-OP-1888.

The Σ-product example was studied under CH by Aguilar-Velázquez and Rojas-Hernández
(Topology Appl. 362 (2025), 109220). Hernández-Hernández, Ramírez-Chávez and Rojas-Hernández
asked for a ZFC example for functional tightness in Problem 7.2 (Topology Appl. 370 (2025),
109434). Theorem 3.9 of Aguilar-Velázquez and Tkachuk (Acta Math. Hungar. 178 (2026),
279–288) uses extended evaluation and an enumeration under Martin’s axiom. Here compactness of
finite powers of each initial face supplies the functions at each stage in ZFC.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.SigmaTightness

/-- Functions on countably tight spaces are continuous if their restrictions to countable
subsets are continuous. -/
theorem functional_of_tight {Y : Type} [TopologicalSpace Y] (h : CountablyTightSpace Y) :
    TkachukCpOpenProblems.HasCountableFunctionalTightness Y := by
  classical
  intro f hf
  apply continuous_iff_isClosed.mpr
  intro F hF
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨S, hS, hSc, hxs⟩ := h.out (f ⁻¹' F) x hx
  let A := insert x S
  let z : A := ⟨x, mem_insert ..⟩
  let T : Set A := (Subtype.val ⁻¹' S)
  have he : Subtype.val '' T = S := by
    ext y
    exact ⟨fun ⟨s, hs, hsy⟩ ↦ hsy ▸ hs, fun hs ↦
      ⟨⟨y, mem_insert_of_mem _ hs⟩, hs, rfl⟩⟩
  have hz : z ∈ closure T := closure_subtype.mpr (he ▸ hxs)
  exact closure_minimal (show T ⊆ (fun y : A ↦ f y.val) ⁻¹' F from fun _ hy ↦ hS hy)
    (hF.preimage (hf A (hSc.insert x))) hz

/-- Extended evaluation at the selected point is continuous on countable subspaces and fails
to be continuous on the whole dense subspace. -/
theorem no_functional_tightness (D : Set (CpSpace X)) (hd : Dense D)
    (u : CpSpace X → I) (hu : ∀ f, Bound f (u f)) :
    ¬TkachukCpOpenProblems.HasCountableFunctionalTightness D := by
  classical
  let : Nonempty (CpSpace X) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩
  obtain ⟨g, hg⟩ := hd.nonempty
  let z : D := ⟨g, hg⟩
  obtain ⟨p, hp⟩ := exists_bad_point D hd g u hu
  let E (f : D) := f.val.val (truncate (u f.val) p)
  have hcount (A : Set D) (hA : A.Countable) : Continuous (fun t : A ↦ E t.val) := by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hA.image (fun f ↦ u f.val))
    have he : (fun t : A ↦ E t.val) = (fun t : A ↦ t.val.val.val (truncate b p)) := by
      funext t
      exact hu _ _ _ fun i hi ↦ (truncate_of_le p hi).trans
        (truncate_of_le p (hi.trans (hb (mem_image_of_mem _ t.property)))).symm
    rw [he]
    have ev : Continuous (fun f : CpSpace X ↦ f.val (truncate b p)) :=
      (continuous_apply _).comp continuous_subtypeVal
    have evD : Continuous (fun f : D ↦ f.val.val (truncate b p)) := ev.comp continuous_subtypeVal
    exact evD.comp continuous_subtypeVal
  intro h
  have hE := h E hcount
  choose f hf he hclose using hp
  let net (k : Finset X × ℕ) : D := ⟨f k.1 k.2, hf k.1 k.2⟩
  have hnet : Tendsto net atTop (𝓝 z) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro x
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    filter_upwards [eventually_ge_atTop (({x} : Finset X), N)] with k hk
    exact (hclose _ _ x (hk.1 (Finset.mem_singleton_self x))).trans_le
      ((by gcongr; exact_mod_cast hk.2 : 1 / ((k.2 : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1)).trans hN.le)
  have hev : Tendsto (E ∘ net) atTop (𝓝 (E z)) := hE.continuousAt.tendsto.comp hnet
  have hh : E z + 1 ≤ E z := le_of_tendsto_of_tendsto tendsto_const_nhds hev
    (Eventually.of_forall fun k ↦ (he k.1 k.2).le)
  linarith

end TopologyByExample.OpenProblems.Solutions.SigmaTightness

namespace TopologyByExample.OpenProblems.Solutions

/-- Every dense subspace of the function space on the countable-support cube has
uncountable functional tightness. -/
theorem SigmaTightness.no_dense_countable_functional_tightness
    (D : Set (CpSpace SigmaTightness.X)) (hd : Dense D) :
    ¬ TkachukCpOpenProblems.HasCountableFunctionalTightness D := by
  classical
  choose S hSc hS using SigmaTightness.exists_support
  choose u hu using fun f ↦ OmegaOne.bddAbove_of_countable (hSc f)
  exact SigmaTightness.no_functional_tightness D hd u fun f x y h ↦
    hS f x y (h.mono fun _ hi ↦ hu f hi)

/-- Negative answer to Tkachuk's question about ordinary tightness (2023 survey). -/
theorem TbeOp0226.disproved : ¬ QagtPartQ3.TkachukCpHasDenseCountablyTightSubspace := by
  intro h
  obtain ⟨D, hd, ht⟩ := h SigmaTightness.X inferInstance
  exact SigmaTightness.no_dense_countable_functional_tightness D hd
    (SigmaTightness.functional_of_tight ht)

/-- Negative answer to the 2011 book formulation about ordinary tightness. -/
theorem TbeOp1888.disproved : ¬ TkachukCpOpenProblems.CpHasDenseCountablyTightSubspace :=
  TbeOp0226.disproved

/-- Negative answer to the stronger question about functional tightness. -/
theorem TbeOp3529.disproved :
    ¬ TkachukCpOpenProblems.CpHasDenseCountableFunctionalTightnessSubspace := by
  intro h
  obtain ⟨D, hd, ht⟩ := h SigmaTightness.X inferInstance
  exact SigmaTightness.no_dense_countable_functional_tightness D hd ht

end TopologyByExample.OpenProblems.Solutions

end

end _Consolidated_003

-- Source: TbeOp0229.lean
section _Consolidated_004

/-!
# The Lindelöf degree is invariant under t-equivalence

This proves Tkachuk, A Cₚ-Theory Problem Book, Vol. 4, Problem 4.2.6. For each compact
part of the output remainder, reverse labels yield a separating set of coordinates of
cardinality at most the input Lindelöf degree, floored at ℵ₀. In the corresponding cube,
basic opens with closures missing the remainder provide compact sets on which finitely
many members of the original open cover suffice. Applying the result in both directions
gives equality.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.BoundedCoord0015
open scoped Cardinal unitInterval
namespace TopologyByExample.OpenProblems.Solutions.CpLindelofDegree

private noncomputable def bounded (r : ℝ) : I :=
  ⟨(compress r + 1)/2, by
    have h := (orderIsoIooNegOneOne ℝ r).property
    change -1 < compress r ∧ compress r < 1 at h
    constructor <;> linarith [h.1, h.2]⟩

private theorem bounded_inj : Injective bounded := by
  intro x y h
  have e := congrArg Subtype.val h
  change (compress x + 1)/2 = (compress y+1)/2 at e
  exact strictMono_compress.injective (by linarith)

private theorem bounded_cont : Continuous bounded :=
  ((continuous_compress.add continuous_const).div_const 2).subtype_mk _

/-- Coordinate families separating all compact remainder sets give a bound on the Lindelöf
degree. -/
theorem degree_of_separated_models {Y : Type} [TopologicalSpace Y] [T35Space Y] (κ : Bound)
    (sep : ∀ P : Set (StoneCech Y), IsClosed P → (∀ y, stoneCechUnit y ∉ P) →
      ∃ D : Set (CpSpace (StoneCech Y)), Small κ D ∧
        ∀ y p, p ∈ P → project D (stoneCechUnit y) ≠ project D p) :
    topLindelofDegree Y ≤ κ.val := by
  classical
  apply csInf_le'
  intro U ho cover
  let V (j : U) := (isInducing_stoneCechUnit.isOpen_iff.mp (ho j.val j.property)).choose
  have vop (j : U) : IsOpen (V j) :=
    (isInducing_stoneCechUnit.isOpen_iff.mp (ho j.val j.property)).choose_spec.1
  have pre (j : U) : stoneCechUnit ⁻¹' V j = j.val :=
    (isInducing_stoneCechUnit.isOpen_iff.mp (ho j.val j.property)).choose_spec.2
  let P := (⋃ j, V j)ᶜ
  have pc : IsClosed P := (isOpen_iUnion vop).isClosed_compl
  have rem (y : Y) : stoneCechUnit y ∉ P := by
    obtain ⟨v, hv, hy⟩ : y ∈ ⋃₀ U := cover ▸ trivial
    have hmem : y ∈ stoneCechUnit ⁻¹' V ⟨v, hv⟩ := (pre ⟨v, hv⟩).symm ▸ hy
    exact fun hn => hn (mem_iUnion.mpr ⟨⟨v, hv⟩, hmem⟩)
  obtain ⟨D, hD, apart⟩ := sep P pc rem
  let q (p : StoneCech Y) (d : D) := bounded (d.val.val p)
  have cq : Continuous q := continuous_pi fun d => bounded_cont.comp d.val.property
  let W := (q '' P)ᶜ
  have wo : IsOpen W := (pc.isCompact.image cq).isClosed.isOpen_compl
  obtain ⟨B, hB, hsize⟩ := Solutions.TbeOp3216.exists_isTopologicalBasis_mk_eq_topWeight (D → I)
  have sb : Small κ B := hsize.le.trans (Solutions.TbeOp3216.topWeight_pi_unitInterval_le κ.prop hD)
  have hw (y : Y) : q (stoneCechUnit y) ∈ W := by
    rintro ⟨p, hp, he⟩
    apply apart y p hp
    apply Subtype.ext
    funext d
    exact bounded_inj ((congrFun he d).symm)
  let good := {b ∈ B | closure b ⊆ W}
  have sg : Small κ good :=
    (Cardinal.mk_le_mk_of_subset (show good ⊆ B from fun _ h => h.1)).trans sb
  have fin (b : good) : ∃ S : Finset U, q ⁻¹' closure b.val ⊆ ⋃ j ∈ S, V j := by
    apply ((isClosed_closure.preimage cq).isCompact).elim_finite_subcover V vop
    intro p hp
    by_contra hn
    exact b.property.2 hp ⟨p, hn, rfl⟩
  choose S hS using fin
  let J := ⋃ b : good, (S b : Set U)
  have hsJ : Small κ J :=
    Small.iUnion κ _ sg fun b => Small.of_countable κ (S b).finite_toSet.countable
  refine ⟨Subtype.val '' J, (by rintro _ ⟨j, -, rfl⟩; exact j.property),
    Small.image κ hsJ Subtype.val, ?_⟩
  apply eq_univ_of_forall
  intro y
  obtain ⟨b, hb, hy, hsub⟩ := hB.exists_closure_subset (wo.mem_nhds (hw y))
  let b' : good := ⟨b, hb, hsub⟩
  obtain ⟨j, hj, hjy⟩ := mem_iUnion₂.mp
    (hS b' (show stoneCechUnit y ∈ q ⁻¹' closure b'.val from subset_closure hy))
  exact ⟨j.val, mem_image_of_mem _ (mem_iUnion.mpr ⟨b', hj⟩),
    (pre j ▸ (show y ∈ stoneCechUnit ⁻¹' V j from hjy))⟩

/-- Each infinite bound on open subcovers transfers across t-equivalence. -/
theorem transfer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T35Space Y]
    (e : CpSpace X ≃ₜ CpSpace Y) (κ : Bound) (hd : topLindelofDegree X ≤ κ.val) :
    topLindelofDegree Y ≤ κ.val := by
  apply degree_of_separated_models κ
  intro P hc disj
  obtain ⟨A, B, C, D, cd, ac, bd, he, st⟩ := witness_families κ hd e P hc disj
  exact ⟨D, cd, separates_of_reverse_hit B D st
    (Solutions.LindelofLabels0077.reverse_hit A B C D ac bd e he)⟩

end TopologyByExample.OpenProblems.Solutions.CpLindelofDegree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0229
open CpLindelofDegree

/-- T-equivalent Tychonoff spaces have equal Lindelöf degree, floored at ℵ₀. -/
theorem proved : TkachukCpVol4.TEquivPreservesLindelofDegree := by
  rintro X Y _ _ _ _ ⟨e⟩
  exact le_antisymm (max_le (le_max_left _ _)
    (transfer e.symm ⟨_, le_max_left _ _⟩ (le_max_right _ _)))
    (max_le (le_max_left _ _) (transfer e ⟨_, le_max_left _ _⟩ (le_max_right _ _)))

end TopologyByExample.OpenProblems.Solutions.TbeOp0229

end

end _Consolidated_004

-- Source: TbeOp0336/Baire.lean
section _Consolidated_005

/-!
# A patch with separated fibers and a clopen refinement

Baire category supplies the patch. A compactness argument lets us exclude far
collisions on an entire clopen neighborhood of a component.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua

variable {X Y : Type} [MetricSpace X] [CompactSpace X]
    [TopologicalSpace Y] [T2Space Y] {f : X → Y}

/-- Quantitative separation of the two points in a fiber. -/
def Gap (f : X → Y) (ε : ℝ) (z : Y) : Prop :=
  ∀ x y, f x = z → f y = z → x ≠ y → ε ≤ dist x y

omit [CompactSpace X] [TopologicalSpace Y] [T2Space Y] in
private theorem far_iff (h : IsExactlyKToOne 2 f) (ε : ℝ) (he : 0 < ε) (z : Y) :
    Gap f ε z ↔ ∃ x y, f x = z ∧ f y = z ∧ ε ≤ dist x y := by
  constructor
  · intro hg
    obtain ⟨x, y, hxy, hx, hy, _⟩ := pair h z
    exact ⟨x, y, hx, hy, hg _ _ hx hy hxy⟩
  · rintro ⟨x, y, hx, hy, hd⟩ a b ha hb hab
    have hxy : x ≠ y := dist_pos.mp (he.trans_le hd)
    rcases pair_unique h hxy (hy.trans hx.symm) (ha.trans hx.symm) with rfl | rfl <;>
      rcases pair_unique h hxy (hy.trans hx.symm) (hb.trans hx.symm) with rfl | rfl <;>
      first | contradiction | exact hd | rwa [dist_comm]

private theorem closed_gap (hf : Continuous f) (h : IsExactlyKToOne 2 f)
    (ε : ℝ) (he : 0 < ε) : IsClosed {z | Gap f ε z} := by
  let C : Set (X × X) := {w | f w.1 = f w.2} ∩ {w | ε ≤ dist w.1 w.2}
  have hc : IsClosed C := (isClosed_eq (hf.comp continuous_fst) (hf.comp continuous_snd)).inter
    (isClosed_le continuous_const continuous_dist)
  have eq : {z | Gap f ε z} = (f ∘ Prod.fst) '' C := by
    ext z
    rw [mem_ofPred_eq, far_iff h ε he]
    constructor
    · rintro ⟨x, y, hx, hy, hd⟩
      exact ⟨(x, y), ⟨hx.trans hy.symm, hd⟩, hx⟩
    · rintro ⟨⟨x, y⟩, ⟨hx, hd⟩, heq⟩
      exact ⟨x, y, heq, hx.symm.trans heq, hd⟩
  rw [eq]
  exact (hc.isCompact.image (hf.comp continuous_fst)).isClosed

/-- A relatively open patch of a compact set has a common positive gap. -/
theorem patch [CompactSpace Y] (hf : Continuous f) (h : IsExactlyKToOne 2 f)
    {K : Set Y} (hk : Reduced f K) :
    ∃ (ε : ℝ) (V W : Set Y), 0 < ε ∧ IsOpen V ∧ IsOpen W ∧ (K ∩ W).Nonempty ∧
      closure W ⊆ V ∧ ∀ z ∈ K ∩ V, Gap f ε z := by
  let := isCompact_iff_compactSpace.mp hk.closed.isCompact
  let := hk.conn.1.to_subtype
  let C (n : ℕ) : Set K := Subtype.val ⁻¹' {z | Gap f (1 / (n + 1 : ℝ)) z}
  have hc (n) : IsClosed (C n) :=
    (closed_gap hf h _ (by positivity)).preimage continuous_subtypeVal
  have cov : ⋃ n, C n = univ := by
    refine eq_univ_of_forall fun z => mem_iUnion.mpr ?_
    obtain ⟨x, y, hxy, hx, hy, _⟩ := pair h z.val
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hxy)
    exact ⟨n, (far_iff h _ (by positivity : (0 : ℝ) < 1 / (n + 1)) _).mpr
      ⟨x, y, hx, hy, hn.le⟩⟩
  obtain ⟨n, z, hz⟩ := nonempty_interior_of_iUnion_of_closed hc cov
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := C n))
  have hzv : z.val ∈ V := (show z ∈ Subtype.val ⁻¹' V from he.symm ▸ hz)
  obtain ⟨F, hf', cf, hfv⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds hzv)
  refine ⟨1 / (n + 1), V, interior F, by positivity, hv, isOpen_interior,
    ⟨z.val, z.property, mem_interior_iff_mem_nhds.mpr hf'⟩,
    (closure_minimal interior_subset cf).trans hfv, ?_⟩
  rintro y ⟨hy, hyv⟩
  exact interior_subset (show (⟨y, hy⟩ : K) ∈ interior (C n) from he ▸
    (show (⟨y, hy⟩ : K) ∈ Subtype.val ⁻¹' V from hyv))

/-- If a compact component contains no pair from a closed relation then a clopen
neighborhood of it still avoids that relation. -/
theorem clopen_square {Z : Type} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
    {R : Set (Z × Z)} (hr : IsClosed R) (z : Z)
    (h : ∀ a ∈ connectedComponent z, ∀ b ∈ connectedComponent z, (a, b) ∉ R) :
    ∃ U : Set Z, IsClopen U ∧ z ∈ U ∧ ∀ a ∈ U, ∀ b ∈ U, (a, b) ∉ R := by
  let I := {s : Set Z // IsClopen s ∧ z ∈ s}
  let : Nonempty I := ⟨⟨univ, isClopen_univ, mem_univ _⟩⟩
  let V (s : I) := s.val ×ˢ s.val
  have hd : Directed (· ⊇ ·) V := by
    intro s t
    exact ⟨⟨s.val ∩ t.val, s.property.1.inter t.property.1, s.property.2, t.property.2⟩,
      fun _ h => ⟨h.1.1, h.2.1⟩, fun _ h => ⟨h.1.2, h.2.2⟩⟩
  have hc (s : I) : IsClosed (V s) := s.property.1.1.prod s.property.1.1
  have hu : (⋂ i, V i) ⊆ Rᶜ := by
    rintro ⟨a, b⟩ hab
    refine h a ?_ b ?_ <;> rw [connectedComponent_eq_iInter_isClopen]
    · exact mem_iInter.mpr fun i => (mem_iInter.mp hab i).1
    · exact mem_iInter.mpr fun i => (mem_iInter.mp hab i).2
  obtain ⟨s, hs⟩ := exists_subset_nhds_of_isCompact' hd (fun i => (hc i).isCompact) hc
    (hr.isOpen_compl.mem_nhdsSet.mpr hu)
  exact ⟨s.val, s.property.1, s.property.2, fun _ ha _ hb => hs ⟨ha, hb⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end

end _Consolidated_005

-- Source: TbeOp0442.lean
section _Consolidated_006

/-!
# Spread and hereditary Lindelöf degree can increase on squaring Cₚ(X)

For a nonempty Tychonoff space `X` built using a matrix coloring on
`ω₂`, the hereditary Lindelöf degree of `Cₚ(X)` is at most `ℵ₁` while
the spread of its square exceeds `ℵ₁`. This answers Arhangel'skii's
questions recorded in Tkachuk, Vol. 2, Problems 4.4.13 and 4.4.14, and
the higher-cardinal questions adjoining Problems 18 and 19 in Chapter 31
of *Open Problems in Topology*.

The construction uses copies of the plane in a product of planes. The
coordinate maps on their own copies preserve a triangle, giving a large
discrete family in the square. For scalar functions, a single line in a
copy realizes any finite list of values. The coloring arranges that in a
long list of pointwise neighbourhoods a later function meets all the tests
of an earlier neighbourhood.

The combinatorial argument follows §1 of S. Shelah, *Colouring and
non-productivity of ℵ₂-c.c.* See the modules culminating in `Matrix`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo TkachukCpOpenProblems Opit1MobiOrderedCpMauldin
noncomputable section

/-- One space witnesses that the spread of the square can exceed even
the hereditary Lindelöf degree of the pointwise function space. -/
theorem exists_example :
    ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧ Nonempty X ∧
      topHereditaryLindelof (CpSpace X) ≤ ℵ₁ ∧
      ℵ₁ < topSpread (CpSpace X × CpSpace X) := by
  obtain ⟨c, hc⟩ := exists_matrixColor
  exact ⟨carrier c, inferInstance, inferInstance, ⟨point c (Classical.arbitrary Omega2) 0⟩,
    hL_le_of_hit (hit_of_matrix hc), spread_square c⟩

/-- Negative answer to TBE-OP-0442 for spread. -/
theorem disproved : ¬ CpSquareSpreadEqual := by
  intro h
  obtain ⟨X, t, ht, hn, hL, hs⟩ := exists_example
  rw [h X ht hn] at hs
  exact hs.not_ge (spread_le_hL.trans hL)

/-- Negative answer to TBE-OP-0441 for hereditary Lindelöf degree. -/
theorem disproved0441 : ¬ CpSquareHereditarilyLindelofDegreeEqual := by
  intro h
  obtain ⟨X, t, ht, hn, hL, hs⟩ := exists_example
  have he := hs.trans_le spread_le_hL
  rw [h X ht hn] at he
  exact he.not_ge hL

/-- The bound on hereditary Lindelöf degree fails already for `κ = ℵ₁` and
the second power (TBE-OP-3502). -/
theorem disproved3502 : ¬ CpHereditarilyLindelofHigherCardFinitePowers := by
  intro h
  obtain ⟨X, t, ht, _, hL, hs⟩ := exists_example
  have he := h ℵ₁ X aleph0_lt_aleph_one.le ht hL 2
  exact hs.not_ge ((spread_le_of_homeomorph Homeomorph.finTwoArrow.symm).trans
    (spread_le_hL.trans he))

/-- The bound on spread fails already for `κ = ℵ₁` and the second power
(TBE-OP-3503). -/
theorem disproved3503 : ¬ CpSpreadHigherCardFinitePowers := by
  intro h
  obtain ⟨X, t, ht, _, hL, hs⟩ := exists_example
  have he := h ℵ₁ X aleph0_lt_aleph_one.le ht (spread_le_hL.trans hL) 2
  exact hs.not_ge ((spread_le_of_homeomorph Homeomorph.finTwoArrow.symm).trans he)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0442

end

end _Consolidated_006

-- Source: TbeOp0445.lean
section _Consolidated_007

/-!
# A compact domain whose pointwise function space fails submeta-Lindelöfness

Dow, Junnila and Pelant, *Weak covering properties of weak topologies*,
Proc. London Math. Soc. (3) 75 (1997), 349–368, give the stronger failure of
weak submeta-Lindelöfness on `Cₚ(βω₂)` (introduction, see also Example 2.10
of the authors' manuscript for a compact quotient). Here we give a direct
argument using that every refinement layer is a cover.

The indicators of the initial segments form a closed discrete family.
Refining a cover which separates them specifies countably many ultrafilter
coordinates at each cut. After pressing down at cuts of cofinality `ω₁`,
one bounded union of intervals realizes all the prescribed values for
uncountably many cuts simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Filter Topology Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0445
open DowkerAlephTwo TkachukCpVol4

private abbrev Point := Ultrafilter Omega2
private abbrev Functions := CpSpace Point

private noncomputable def liftSet (A : Set Omega2) : Functions :=
  ⟨{p : Point | A ∈ p}.indicator (fun _ ↦ 1),
    IsClopen.continuous_indicator
      ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩ continuous_const⟩

private theorem liftSet_one {A : Set Omega2} {p : Point} (hp : A ∈ p) :
    (liftSet A).val p = 1 :=
  indicator_of_mem (s := {p : Point | A ∈ p}) hp (fun _ ↦ (1 : ℝ))

private theorem liftSet_zero {A : Set Omega2} {p : Point} (hp : A ∉ p) :
    (liftSet A).val p = 0 :=
  indicator_of_notMem (s := {p : Point | A ∈ p}) hp (fun _ ↦ (1 : ℝ))

private noncomputable def cut (i : Omega2) : Functions := liftSet (Iio i)

private def cover : Set (Set Functions) :=
  {U | IsOpen U ∧ ∀ i j, cut i ∈ U → cut j ∈ U → i = j}

/-- Compactness handles the limit cuts. At a single coordinate with value one
we can exclude every cut indexed by a principal point with value one. -/
private theorem exclude_ones (g : Functions) :
    ∃ U : Set Functions, IsOpen U ∧ g ∈ U ∧ ∀ i, cut i ∈ U → g.val (pure i) ≠ 1 := by
  let S := {i : Omega2 | g.val (pure i) = 1}
  by_cases hs : S.Nonempty
  · have : Nonempty S := hs.to_subtype
    let B (i : S) := {p : Point | Iio i.val ∈ p}
    have hm : Monotone B := fun _ _ hij _ hp ↦ mem_of_superset hp (Iio_subset_Iio hij)
    have hk : IsCompact (g.val ⁻¹' {1}) :=
      (isClosed_singleton.preimage g.property).isCompact
    have hmiss : ¬ g.val ⁻¹' {1} ⊆ ⋃ i, B i := by
      intro hc
      obtain ⟨i, hi⟩ := hk.elim_directed_cover B (fun _ ↦ ultrafilter_isOpen_basic _)
        hc hm.directed_le
      exact lt_irrefl i.val (Ultrafilter.mem_pure.mp (hi (show pure i.val ∈ g.val ⁻¹' {1}
        from i.property)))
    obtain ⟨p, hp, hn⟩ := not_subset.mp hmiss
    refine ⟨{f : Functions | f.val p ≠ 0}, isOpen_ne_fun (TbeOp3534.continuous_eval p)
      continuous_const, ?_, ?_⟩
    · exact (show g.val p = 1 from hp).trans_ne one_ne_zero
    · intro i hi he
      exact hi (liftSet_zero fun h ↦ hn (mem_iUnion.mpr ⟨⟨i, he⟩, h⟩))
  · exact ⟨univ, isOpen_univ, mem_univ _, fun i _ h ↦ hs ⟨i, h⟩⟩

private theorem cover_all : ⋃₀ cover = Set.univ := by
  refine eq_univ_of_forall fun g ↦ ?_
  obtain ⟨U, ho, hg, hu⟩ := exclude_ones g
  let S := {i : Omega2 | g.val (pure i) ≠ 1}
  by_cases hs : S.Nonempty
  · let b := wellFounded_lt.min S hs
    let V := {f : Functions | f.val (pure b) ≠ 1}
    have hv : IsOpen V := isOpen_ne_fun (TbeOp3534.continuous_eval (pure b)) continuous_const
    have he : ∀ i, cut i ∈ U ∩ V → i = b := by
      intro i hi
      refine le_antisymm (le_of_not_gt fun h ↦ hi.2 (liftSet_one
        (Ultrafilter.mem_pure.mpr h))) ?_
      exact not_lt.mp (wellFounded_lt.not_lt_min S (hu i hi.1))
    exact mem_sUnion.mpr ⟨U ∩ V, ⟨ho.inter hv, fun i j hi hj ↦
      (he i hi).trans (he j hj).symm⟩, hg, wellFounded_lt.min_mem S hs⟩
  · exact mem_sUnion.mpr ⟨U, ⟨ho, fun i _ hi _ ↦ (hs ⟨i, hu i hi⟩).elim⟩, hg⟩

/-- A countable set of probes at a cut of cofinality `ω₁` has a common
earlier cut for every probe already containing an earlier segment. -/
private theorem lower_bound (i : Omega2) (hi : i ∈ E) (P : Set Point) (hP : P.Countable) :
    ∃ a < i, ∀ p ∈ P, (∃ j < i, Iio j ∈ p) → Iio a ∈ p := by
  let Q := {p ∈ P | ∃ j < i, Iio j ∈ p}
  have : Countable Q := hP.mono (sep_subset _ _)
  choose j hj hp using fun p : Q ↦ p.property.2
  obtain ⟨a, ha, he⟩ := exists_bound_of_mem_E hi (countable_range j)
    (by rintro _ ⟨p, rfl⟩; exact hj p)
  refine ⟨a, ha, fun p hp' h ↦ ?_⟩
  let q : Q := ⟨p, hp', h⟩
  exact mem_of_superset (hp q) (Iio_subset_Iio (he _ (mem_range_self q)).le)

/-- The analogous upper bound includes all the probes which see any
bounded set, including those which first see a cut above `i`. -/
private theorem upper_bound (i : Omega2) (P : Set Point) (hP : P.Countable) :
    ∃ b > i, ∀ p ∈ P, (∃ j, Iio j ∈ p) → Iio b ∈ p := by
  let Q := {p ∈ P | ∃ j, Iio j ∈ p}
  have : Countable Q := hP.mono (sep_subset _ _)
  choose j hj using fun p : Q ↦ p.property.2
  obtain ⟨b, he⟩ := exists_gt_of_countable ((countable_range j).insert i)
  refine ⟨b, he i (mem_insert _ _), fun p hp h ↦ ?_⟩
  let q : Q := ⟨p, hp, h⟩
  exact mem_of_superset (hj q) (Iio_subset_Iio
    (he _ (mem_insert_of_mem _ (mem_range_self q))).le)

private theorem bounded (f : Omega1 → Omega2) : ∃ b, ∀ α, f α < b := by
  by_contra! hn
  have hc : IsCofinal (range f) := fun x ↦ by
    obtain ⟨a, ha⟩ := hn x
    exact ⟨f a, mem_range_self _, ha⟩
  have h : Order.cof Omega2 ≤ #Omega1 := (Order.cof_le hc).trans mk_range_le
  rw [cof_omega2, mk_omega1] at h
  exact (Order.lt_succ _).not_ge h

/-- At every countable stage choose a left endpoint beyond all previously
specified right endpoints. -/
private theorem intervals (s b : Omega2 → Omega2) :
    ∃ a : Omega1 → Omega2, ∀ ξ η, ξ < η → b (s (a ξ)) < a η := by
  have aux (η : Omega1) (u : ∀ ξ : Omega1, ξ < η → Omega2) :
      ∃ t, ∀ ξ (h : ξ < η), b (s (u ξ h)) < t := by
    have : Countable (Iio η) := countable_Iio_omega1 η
    obtain ⟨t, ht⟩ := exists_gt_of_countable
      (countable_range fun ξ : Iio η ↦ b (s (u ξ.val ξ.property)))
    exact ⟨t, fun ξ h ↦ ht _ (mem_range_self (⟨ξ, h⟩ : Iio η))⟩
  let step (η) (u) := (aux η u).choose
  let a : Omega1 → Omega2 := wellFounded_lt.fix step
  refine ⟨a, fun ξ η h ↦ ?_⟩
  have he : a η = step η (fun ζ _ ↦ a ζ) := wellFounded_lt.fix_eq step η
  rw [he]
  exact (aux η (fun ζ _ ↦ a ζ)).choose_spec ξ h

/-- One indicator realizes the requested values on uncountably many of
the countable coordinate sets. The interval ending at `i ξ` is essential
for an ultrafilter seeing this cut but no earlier one. -/
private theorem simultaneous (P : Omega2 → Set Point) (hP : ∀ i, (P i).Countable) :
    ∃ (g : Functions) (i : Omega1 → Omega2), StrictMono i ∧
      ∀ ξ, EqOn g.val (cut (i ξ)).val (P (i ξ)) := by
  classical
  choose! d hd hl using fun j (hj : j ∈ E) ↦ lower_bound j hj (P j) (hP j)
  obtain ⟨γ, hγ⟩ := exists_cofinal_fiber hd
  choose s hs hs' hgt using fun x ↦ hγ (max γ x)
  choose b hb hu using fun j ↦ upper_bound j (P j) (hP j)
  obtain ⟨a, ha⟩ := intervals s b
  let i := fun ξ ↦ s (a ξ)
  have hγi (ξ) : γ < i ξ := (le_max_left γ _).trans_lt (hgt (a ξ))
  have hai (ξ) : a ξ < i ξ := (le_max_right γ _).trans_lt (hgt (a ξ))
  have hm : StrictMono i := fun ξ η h ↦
    (hb (i ξ)).trans ((ha ξ η h).trans (hai η))
  let A := Iio γ ∪ ⋃ ξ, Ico (a ξ) (i ξ)
  obtain ⟨B, hB⟩ := bounded i
  refine ⟨liftSet A, i, hm, fun ξ p hp ↦ ?_⟩
  by_cases hc : Iio (i ξ) ∈ p
  · refine (liftSet_one ?_).trans (liftSet_one hc).symm
    by_cases he : Iio (a ξ) ∈ p
    · have hg : Iio γ ∈ p := by
        rw [← hs' (a ξ)]
        exact hl _ (hs (a ξ)) p hp ⟨_, hai ξ, he⟩
      exact mem_of_superset hg subset_union_left
    · refine mem_of_superset (inter_mem hc (Ultrafilter.compl_mem_iff_notMem.mpr he)) ?_
      intro x hx
      exact Or.inr (mem_iUnion.mpr ⟨ξ, not_lt.mp hx.2, hx.1⟩)
  · refine (liftSet_zero ?_).trans (liftSet_zero hc).symm
    intro hA
    have hiB : Iio B ∈ p := by
      refine mem_of_superset hA ?_
      rintro x (hx | hx)
      · exact lt_trans hx ((hγi ξ).trans (hB ξ))
      · obtain ⟨η, hη⟩ := mem_iUnion.mp hx
        exact hη.2.trans (hB η)
    have hbi := hu (i ξ) p hp ⟨_, hiB⟩
    refine hc (mem_of_superset (inter_mem hA hbi) ?_)
    rintro x ⟨hx | hx, hxb⟩
    · exact lt_trans hx (hγi ξ)
    · obtain ⟨η, hη⟩ := mem_iUnion.mp hx
      rcases le_or_gt η ξ with h | h
      · exact hη.2.trans_le (hm.monotone h)
      · exact ((ha ξ η h).not_ge (hη.1.trans (le_of_lt hxb))).elim

private theorem probes (g : Functions) (V : ℕ → Set Functions)
    (ho : ∀ n, IsOpen (V n)) (hg : ∀ n, g ∈ V n) :
    ∃ P : Set Point, P.Countable ∧ ∀ f : Functions, EqOn f.val g.val P → ∀ n, f ∈ V n := by
  choose F u hu hs using fun n ↦ TbeOp3534.exists_finset_of_isOpen (ho n) (hg n)
  refine ⟨⋃ n, (F n : Set Point), countable_iUnion fun n ↦ (F n).countable_toSet,
    fun f hf n ↦ hs n f fun p hp ↦ ?_⟩
  rw [hf (mem_iUnion.mpr ⟨n, hp⟩)]
  exact (hu n p hp).2

/-- On the compact space of ultrafilters on the discrete set `ω₂`, the
pointwise topology on continuous real functions is not submeta-Lindelöf. -/
theorem not_submetaLindelof :
    ¬ IsSubmetaLindelof (CpSpace (Ultrafilter Omega2)) := by
  intro h
  obtain ⟨𝒱, hV, hcount⟩ := h cover (fun _ hU ↦ hU.1) cover_all
  have hex (i : Omega2) (n : ℕ) : ∃ V ∈ 𝒱 n, cut i ∈ V :=
    mem_sUnion.mp ((hV n).2.symm ▸ mem_univ _)
  choose V hv hc using hex
  have hinj (n : ℕ) : Function.Injective (fun i ↦ V i n) := by
    intro i j he
    change V i n = V j n at he
    obtain ⟨U, hU, hs⟩ := ((hV n).1 (V i n) (hv i n)).2
    exact hU.2 i j (hs (hc i n)) (hs (he.symm ▸ hc j n))
  choose P hp hg using fun i ↦ probes (cut i) (V i)
    (fun n ↦ ((hV n).1 _ (hv i n)).1) (hc i)
  obtain ⟨g, i, hi, he⟩ := simultaneous P hp
  obtain ⟨n, hn⟩ := hcount g
  let T := {U ∈ 𝒱 n | g ∈ U}
  let e : Omega1 → T := fun ξ ↦ ⟨V (i ξ) n, hv _ _, hg _ g (he ξ) n⟩
  have hin : Function.Injective e := fun _ _ heq ↦
    hi.injective (hinj n (congrArg Subtype.val heq))
  have hle : #Omega1 ≤ ℵ₀ :=
    (mk_le_of_injective hin).trans (le_aleph0_iff_set_countable.mpr hn)
  rw [mk_omega1] at hle
  exact aleph0_lt_aleph_one.not_ge hle

/-- Negative answer to Arhangel'skii's question (Tkachuk, Vol. 4, 4.7.2, TBE-OP-0445). -/
theorem disproved : ¬ CompactCpSubmetaLindelof :=
  fun h ↦ not_submetaLindelof (h _ inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp0445

end

end _Consolidated_007

-- Source: TbeOp0641.lean
section _Consolidated_008

/-!
# Covering dimension under ambient t-equivalence

An ambient homeomorphism taking the continuous real functions on one space onto those on
another restricts to a homeomorphism for the pointwise topologies. Apply dimension invariance
for t-equivalent spaces in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0641

/-- Ambient t-equivalence of Tychonoff spaces preserves every cozero covering dimension bound. -/
theorem proved : TkachukCpVol4.ATEquivPreservesCoveringDim := by
  rintro X Y _ _ hX hY ⟨φ, hφ⟩ n
  let e : CpSpace X ≃ₜ CpSpace Y :=
    (φ.image {f : X → ℝ | Continuous f}).trans (Homeomorph.setCongr hφ)
  exact ⟨TbeOp0015.proved X Y n hX hY ⟨e⟩, TbeOp0015.proved Y X n hY hX ⟨e.symm⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0641

end

end _Consolidated_008

-- Source: TbeOp0843.lean
section _Consolidated_009

/-!
# Countability and infinite cardinality from the second pointwise function space

We prove the countability case of Tkachuk's Problem 4.6.7 in volume 1
and the infinite-cardinal statement of Problem 4.5.11 in volume 4.
We bound the character on a countable cover by finite witness tests inspired
by Krupski's *On the t-equivalence relation* (arXiv:1207.6699, Theorem 2.2).
Baire category converts the character bound to a cardinal bound. To separate
finite from infinite spaces, transfer σ-compactness directly by the same tests.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp3534

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0843

noncomputable section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Infinite upper bounds on cardinality pass across a homeomorphism of second
pointwise function spaces. -/
theorem mk_le_of_homeo [T35Space X]
    (e : CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) {κ : Cardinal.{0}}
    (hk : ℵ₀ ≤ κ) (hy : #Y ≤ κ) : #X ≤ κ := by
  have : T35Space (CpSpace X) := by unfold CpSpace; infer_instance
  have : T35Space (CpSpace Y) := by unfold CpSpace; infer_instance
  apply mk_le_of_cover hk (fun i : ℕ × ℕ ↦
    Stratum e.symm (1 / ((i.1 : ℝ) + 1)) i.2)
  · exact fun _ ↦ character_stratum _ hk (by positivity) (character_cp Y hk hy) _
  · intro f
    obtain ⟨m, n, h⟩ := mem_stratum e.symm f
    exact ⟨(m, n), h⟩

/-- A finite space cannot have the same second pointwise function space,
up to homeomorphism, as an infinite one. -/
theorem finite_of_homeo [T35Space X] [T35Space Y] [Finite X]
    (e : CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) : Finite Y := by
  have : T35Space (CpSpace Y) := by unfold CpSpace; infer_instance
  have : Nonempty (CpSpace X) := ⟨zero X⟩
  have := sigma_of_finite X
  have := sigma_of_homeo e
  exact finite_of_sigma

/-- TBE-OP-0843. -/
theorem countability : TkachukCpOpenProblems.DoubleCpHomeoPreservesCountability := by
  rintro X Y _ _ _ _ hY ⟨e⟩
  exact mk_le_aleph0_iff.mp (mk_le_of_homeo e le_rfl mk_le_aleph0)

/-- TBE-OP-1475. -/
theorem cardinality : TkachukCpVol4.CpCpHomeoPreservesCardinality := by
  rintro X Y _ _ κ _ _ hk ⟨e⟩ rfl
  have : Infinite X := by
    by_contra! hf
    exact (not_finite_iff_infinite.mpr (aleph0_le_mk_iff.mp hk)) (finite_of_homeo e)
  exact le_antisymm (mk_le_of_homeo e hk le_rfl) (mk_le_of_homeo e.symm (aleph0_le_mk X) le_rfl)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0843

end

end _Consolidated_009
