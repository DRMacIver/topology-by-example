/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Theorems.LuzinPairBasic
import TopologyByExample.Theorems.LuzinPairTail
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Data.Finset.Sort
import Mathlib.Topology.Separation.GDelta

/-!
# Selecting from ω-covers of a subspace of the Michael line

Suppose a sequence of reals indexed by the countable ordinals has all sufficiently late
increasing tuples in each prescribed residual set. Adjoin the rationals and give this set
the subspace topology from the Michael line. In an ω-cover, sets covering rational tuples
contain traces of ordinary open boxes about those tuples. Their union covers all late
tuples. Induction on tuple length accounts for the countably many possible early indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set TopologicalSpace
open scoped Topology

namespace TopologyByExample.MichaelLine

/-- A sequence of reals together with the rationals, as a subspace of the Michael line. -/
@[expose] public def withRationals (x : OmegaOne → ℝ) : Set MichaelLine :=
  {p | toReal p ∈ range x ∨ toReal p ∈ range (fun q : ℚ ↦ (q : ℝ))}

/-- Projection to the ordinary line gives a Gδ diagonal on every Michael subspace. -/
public theorem isGδ_diagonal_subspace (S : Set MichaelLine) : IsGδ (diagonal S) := by
  let f (p : S) := toReal p
  have hi : Function.Injective f := toReal.injective.comp Subtype.val_injective
  have hc : Continuous f := continuous_toReal.comp continuous_subtypeVal
  have hd : IsClosed (diagonal ℝ) := isClosed_diagonal
  have he : diagonal S = (fun p : S × S ↦ (f p.1, f p.2)) ⁻¹' diagonal ℝ := by
    ext ⟨p, q⟩
    exact hi.eq_iff.symm
  rw [he]
  exact hd.isGδ.preimage ((hc.comp continuous_fst).prodMk (hc.comp continuous_snd))

namespace withRationals

variable (x : OmegaOne → ℝ)

private noncomputable def value (a : OmegaOne) : withRationals x :=
  ⟨toReal.symm (x a), Or.inl ⟨a, (toReal_symm_apply _).symm⟩⟩

private noncomputable def rational (q : ℚ) : withRationals x :=
  ⟨toReal.symm q, Or.inr ⟨q, (toReal_symm_apply _).symm⟩⟩

variable {x}

/-- If the range is uncountable, the isolated irrational points form an uncountable
discrete subspace. -/
public theorem exists_discrete (hx : ¬ (range x).Countable) :
    ∃ D : Set (withRationals x), IsDiscrete D ∧ ¬ D.Countable := by
  let D : Set (withRationals x) := {p | Irrational (toReal p)}
  have hd : IsDiscrete D := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun p hp ↦ ?_
    refine ⟨Subtype.val ⁻¹' {(p : MichaelLine)},
      (isOpen_singleton hp).preimage continuous_subtypeVal, ?_⟩
    ext y
    constructor
    · exact fun hy ↦ Subtype.ext hy.1
    · rintro rfl
      exact ⟨rfl, hp⟩
  refine ⟨D, hd, fun hc ↦ hx ?_⟩
  refine ((hc.image (fun p ↦ toReal p)).union
    (countable_range (fun q : ℚ ↦ (q : ℝ)))).mono ?_
  rintro _ ⟨a, rfl⟩
  by_cases ha : Irrational (x a)
  · refine Or.inl ⟨value x a, ?_, toReal_symm_apply _⟩
    simpa only [D, mem_ofPred_eq, value, toReal_symm_apply] using ha
  exact Or.inr (not_not.mp ha)

/-- The largest ordinary open set whose trace lies in the given set. -/
private def ordinary (U : Set (withRationals x)) : Set ℝ :=
  interior {r | ∀ p : withRationals x, toReal p = r → p ∈ U}

private theorem rational_mem_ordinary {q : ℚ} {U : Set (withRationals x)} (ho : IsOpen U)
    (hq : rational x q ∈ U) : (q : ℝ) ∈ ordinary U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp ho
  have hrat : ¬Irrational (toReal (toReal.symm q)) := by
    rw [toReal_symm_apply]
    exact q.not_irrational
  obtain ⟨W, hw, hsub⟩ := (mem_nhds_of_not_irrational hrat).mp (hV.mem_nhds hq)
  rw [toReal_symm_apply] at hw
  refine mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset hw ?_)
  rintro r hr p rfl
  exact hsub hr

private theorem select_late (hx : LuzinPair.TailGeneric x) (m : ℕ)
    {F : Set (withRationals x)} (hF : F.Finite)
    (C : ℕ → Set (Set (withRationals x))) (hC : ∀ n, CoverGames.Legal .omega (C n)) :
    ∃ f : ℕ → Set (withRationals x), (∀ n, f n ∈ C n) ∧ ∃ a : OmegaOne,
      ∀ t : Fin m → OmegaOne, StrictMono t → (∀ i, a ≤ t i) →
        ∃ n, F ⊆ f n ∧ ∀ i, value x (t i) ∈ f n := by
  obtain ⟨e, he⟩ := exists_surjective_nat (Fin m → ℚ)
  choose f hf hs using fun n ↦ (hC n).2.2.2 (F ∪ range (rational x ∘ e n))
    (hF.union (finite_range _))
  let D := ⋃ n, ⋂ i : Fin m, {t : Fin m → ℝ | t i ∈ ordinary (f n)}
  have ho : IsOpen D := isOpen_iUnion fun n ↦ isOpen_iInter_of_finite fun i ↦
    isOpen_interior.preimage (continuous_apply i)
  have hd : Dense D := by
    have hr : DenseRange (Pi.map (fun _ : Fin m ↦ fun q : ℚ ↦ (q : ℝ))) :=
      DenseRange.piMap fun _ ↦ Rat.denseRange_cast
    apply hr.mono
    rintro _ ⟨q, rfl⟩
    obtain ⟨n, rfl⟩ := he q
    exact mem_iUnion.mpr ⟨n, mem_iInter.mpr fun i ↦
      rational_mem_ordinary ((hC _).2.1 _ (hf n)) (hs n (Or.inr (mem_range_self i)))⟩
  obtain ⟨a, ha⟩ := hx m D (residual_of_dense_open ho hd)
  refine ⟨f, hf, a, fun t ht hl ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (ha t ht hl)
  refine ⟨n, subset_union_left.trans (hs n), fun i ↦ ?_⟩
  exact interior_subset (mem_iInter.mp hn i) _ (toReal_symm_apply _)

/-- After treating the late tuples, use a separate block for each possible early
first index and apply the induction hypothesis to the remaining entries. -/
private theorem select_tuples (hx : LuzinPair.TailGeneric x) (m : ℕ)
    {F : Set (withRationals x)} (hF : F.Finite)
    (C : ℕ → Set (Set (withRationals x))) (hC : ∀ n, CoverGames.Legal .omega (C n)) :
    ∃ f : ℕ → Set (withRationals x), (∀ n, f n ∈ C n) ∧
      ∀ t : Fin m → OmegaOne, StrictMono t → ∃ n, F ⊆ f n ∧ ∀ i, value x (t i) ∈ f n := by
  classical
  induction m generalizing F C with
  | zero =>
    choose f hf hs using fun n ↦ (hC n).2.2.2 F hF
    exact ⟨f, hf, fun _ _ ↦ ⟨0, hs 0, fun i ↦ i.elim0⟩⟩
  | succ m ih =>
    obtain ⟨f, hf, a, ha⟩ := select_late hx (m + 1) hF
      (fun n ↦ C (Nat.pair 0 n)) (fun n ↦ hC _)
    let : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
    let : Nonempty (Iic a) := ⟨⟨a, self_mem_Iic⟩⟩
    obtain ⟨e, he⟩ := exists_surjective_nat (Iic a)
    choose g hg hu using fun j : ℕ ↦ ih (hF.insert (value x (e j)))
      (fun n ↦ C (Nat.pair (j + 1) n)) (fun n ↦ hC _)
    let v (j : ℕ) := Nat.casesOn (motive := fun _ ↦ ℕ → Set (withRationals x)) j f g
    refine ⟨fun n ↦ v n.unpair.1 n.unpair.2, ?_, fun t ht ↦ ?_⟩
    · intro n
      obtain ⟨i, j, rfl⟩ : ∃ i j, Nat.pair i j = n := ⟨_, _, Nat.pair_unpair n⟩
      simp only [Nat.unpair_pair]
      cases i with
      | zero => exact hf j
      | succ i => exact hg i j
    rcases le_total a (t 0) with hl | hl
    · obtain ⟨n, hn⟩ := ha t ht (fun i ↦ hl.trans (ht.monotone (Fin.zero_le i)))
      exact ⟨Nat.pair 0 n, by simp only [Nat.unpair_pair]; exact hn⟩
    obtain ⟨j, hj⟩ := he ⟨t 0, hl⟩
    have ht' : StrictMono (t ∘ Fin.succ) := fun _ _ hlt ↦ ht (Fin.succ_lt_succ_iff.mpr hlt)
    obtain ⟨n, hs, hn⟩ := hu j (t ∘ Fin.succ) ht'
    rw [hj] at hs
    refine ⟨Nat.pair (j + 1) n, ?_⟩
    simp only [Nat.unpair_pair]
    exact ⟨(subset_insert _ _).trans hs, Fin.cases (hs (mem_insert _ _)) hn⟩

private theorem finite_representation {F : Set (withRationals x)} (hF : F.Finite) :
    ∃ (A : Finset ℚ) (B : Finset OmegaOne),
      F ⊆ rational x '' (A : Set ℚ) ∪ value x '' (B : Set OmegaOne) := by
  classical
  induction F, hF using Set.Finite.induction_on with
  | empty => exact ⟨∅, ∅, empty_subset _⟩
  | @insert p F _ _ ih =>
    obtain ⟨A, B, hs⟩ := ih
    rcases p.property with ⟨a, ha⟩ | ⟨q, hq⟩
    · have he : value x a = p := Subtype.ext (toReal.injective ((toReal_symm_apply _).trans ha))
      refine ⟨A, insert a B, insert_subset (Or.inr ⟨a, Finset.mem_insert_self _ _, he⟩) ?_⟩
      exact hs.trans (union_subset_union_right _ (image_mono (Finset.subset_insert a B)))
    · have he : rational x q = p :=
        Subtype.ext (toReal.injective ((toReal_symm_apply _).trans hq))
      refine ⟨insert q A, B, insert_subset (Or.inl ⟨q, Finset.mem_insert_self _ _, he⟩) ?_⟩
      exact hs.trans (union_subset_union_left _ (image_mono (Finset.subset_insert q A)))

private theorem select_finite (hx : LuzinPair.TailGeneric x)
    (C : ℕ → Set (Set (withRationals x))) (hC : ∀ n, CoverGames.Legal .omega (C n)) :
    ∃ f : ℕ → Set (withRationals x), (∀ n, f n ∈ C n) ∧
      ∀ F : Set (withRationals x), F.Finite → ∃ n, F ⊆ f n := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat (Finset ℚ × ℕ)
  choose f hf hs using fun j : ℕ ↦ select_tuples hx (e j).2
    ((e j).1.finite_toSet.image (rational x)) (fun n ↦ C (Nat.pair j n)) (fun n ↦ hC _)
  refine ⟨fun n ↦ f n.unpair.1 n.unpair.2, fun n ↦ ?_, fun F hF ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using hf n.unpair.1 n.unpair.2
  obtain ⟨A, B, hsub⟩ := finite_representation hF
  obtain ⟨j, hj⟩ := he (A, B.card)
  have h := hs j
  rw [hj] at h
  obtain ⟨n, ha, hb⟩ := h (B.orderEmbOfFin rfl) (B.orderEmbOfFin rfl).strictMono
  refine ⟨Nat.pair j n, ?_⟩
  simp only [Nat.unpair_pair]
  refine hsub.trans (union_subset ha ?_)
  rintro _ ⟨a, ha', rfl⟩
  have hm : a ∈ range (B.orderEmbOfFin rfl) := by
    rw [Finset.range_orderEmbOfFin]
    exact ha'
  obtain ⟨i, rfl⟩ := hm
  exact hb i

/-- Adjoining the rationals in the Michael line to the range of a sequence with
eventual residual membership in finite powers gives an ω-Rothberger space. -/
public theorem omegaRothberger (hx : LuzinPair.TailGeneric x) :
    CoverGames.Wins .omega .one .sequence (withRationals x) := by
  classical
  choose! f hf hs using select_finite hx
  refine ⟨fun C n ↦ {f C n}, ?_, fun C hC ↦ ?_⟩
  · intro C D n h
    rw [show C = D from funext fun i ↦ h i trivial]
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf C hC n), _, rfl⟩, fun F hF ↦ ?_⟩
  obtain ⟨n, hn⟩ := hs C hC F hF
  exact ⟨f C n, mem_iUnion.mpr ⟨n, rfl⟩, hn⟩

end withRationals

/-- Under CH a subspace of the Michael line has a Gδ diagonal, is ω-Rothberger
and has an uncountable discrete subspace. -/
public theorem exists_omegaRothberger_subspace_of_ch
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ S : Set MichaelLine, IsGδ (diagonal S) ∧ CoverGames.Wins .omega .one .sequence S ∧
      ∃ D : Set S, IsDiscrete D ∧ ¬ D.Countable := by
  obtain ⟨x, y, hx, hy, hxy⟩ := LuzinPair.exists_pair (X := ℝ) hCH
  have h : ∃ z : OmegaOne → ℝ, LuzinPair.TailGeneric z ∧ ¬(range z).Countable := by
    by_cases hc : (range x).Countable
    · refine ⟨y, hy, fun hc' ↦ not_countable_univ (α := ℝ) ?_⟩
      refine ((hc.prod hc').image (fun p ↦ p.1 + p.2)).mono fun r _ ↦ ?_
      obtain ⟨a, ha, b, hb, hr⟩ := hxy r
      exact ⟨(a, b), ⟨ha, hb⟩, hr⟩
    exact ⟨x, hx, hc⟩
  obtain ⟨z, hz, hc⟩ := h
  exact ⟨withRationals z, isGδ_diagonal_subspace _, withRationals.omegaRothberger hz,
    withRationals.exists_discrete hc⟩

end TopologyByExample.MichaelLine
