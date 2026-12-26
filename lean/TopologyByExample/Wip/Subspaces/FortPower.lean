/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Theorems.SparseTwin044
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.SparseTwin011

/-!
# An open subspace of an Eberlein compactum failing countable metacompactness

Take a countable power of the Fort space on a large discrete set. In the
complement of the constant sequence at infinity, the closed sets requiring
successively longer initial segments to be infinite decrease to the empty
set. Every choice of open supersets has a common point by a free-set argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Cardinal
open scoped OnePoint

namespace TopologyByExample.SubspaceExperiment

namespace FortPower

variable {A : Type} [TopologicalSpace A] [DiscreteTopology A]

private abbrev deleted (A : Type) := ({fun _ ↦ ∞}ᶜ : Set (ℕ → OnePoint A))

private def spike (a : A) (n : ℕ) : deleted A :=
  ⟨fun m ↦ if m = n then ↑a else ∞, by
    intro h
    exact OnePoint.coe_ne_infty a ((ite_eq_left rfl).symm.trans (congrFun h n))⟩

/-- Near a point with just one finite entry, a basic open set excludes only
finitely many possible values at all other positions combined. -/
private theorem exclusions {a : A} {n : ℕ} {G : Set (deleted A)} (ho : IsOpen G)
    (ha : spike a n ∈ G) :
    ∃ F : Set A, F.Finite ∧ ∀ x : deleted A, x.val n = ↑a →
      (∀ m, m ≠ n → ∃ b ∉ F, x.val m = ↑b) → x ∈ G := by
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨s, V, hv, hsub⟩ := isOpen_pi_iff.mp hu (spike a n).val ha
  let E (m : ℕ) := ((↑) ⁻¹' V m : Set A)ᶜ
  have hfin (m) (hm : m ∈ (s : Set ℕ) \ {n}) : (E m).Finite := by
    have hi : ∞ ∈ V m := by
      simpa only [spike, ite_eq_right (show m ≠ n from hm.2)] using (hv m hm.1).2
    exact isCompact_iff_finite.mp ((OnePoint.isOpen_iff_of_mem hi).mp (hv m hm.1).1).2
  refine ⟨_, (s.finite_toSet.sdiff).biUnion hfin, fun x hx h ↦ hsub ?_⟩
  intro m hm
  by_cases he : m = n
  · subst m
    rw [hx]
    simpa only [spike, ↓reduceIte] using (hv n hm).2
  obtain ⟨b, hb, heq⟩ := h m he
  rw [heq]
  exact by_contra fun h' ↦ hb (mem_iUnion₂.mpr ⟨m, ⟨hm, he⟩, h'⟩)

private theorem common (hA : 𝔠 < #A) {G : ℕ → Set (deleted A)} (ho : ∀ n, IsOpen (G n))
    (hg : ∀ a n, spike a n ∈ G n) : ∃ x, ∀ n, x ∈ G n := by
  choose F hf h using fun a n ↦ exclusions (ho n) (hg a n)
  let H (a : A) := ⋃ n, F a n
  have hc (a : A) : #(H a) ≤ ℵ₀ :=
    mk_le_aleph0_iff.mpr (countable_iUnion fun n ↦ (hf a n).countable).to_subtype
  obtain ⟨B, hB, hfree⟩ := Hajnal.regular_free_subset (I := ℝ) H ℵ₀ (Order.succ 𝔠)
    le_rfl (by rw [mk_real]; exact aleph0_lt_continuum) (by rw [mk_real]; exact Order.lt_succ _)
    (isRegular_succ aleph0_le_continuum) (Order.succ_le_of_lt hA) hc
  have : Infinite B := infinite_iff.mpr
    (aleph0_le_continuum.trans ((Order.lt_succ _).le.trans_eq hB.symm))
  let b := Infinite.natEmbedding B
  let x : deleted A := ⟨fun n ↦ ↑(b n).val, fun e ↦ OnePoint.coe_ne_infty _ (congrFun e 0)⟩
  refine ⟨x, fun n ↦ h (b n) n x rfl fun m hmn ↦ ⟨(b m).val, ?_, rfl⟩⟩
  exact fun hm ↦ hfree (b n).property (b m).property
    (fun he ↦ hmn (b.injective (Subtype.ext he.symm))) (mem_iUnion.mpr ⟨n, hm⟩)

private theorem closedLevel (s : Set ℕ) :
    IsClosed {x : deleted A | ∀ n ∈ s, x.val n = ∞} := by
  simp only [ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_apply n).comp continuous_subtypeVal) continuous_const

/-- The open puncture fails countable metacompactness. -/
theorem not_countablyMetacompact (hA : 𝔠 < #A) :
    ¬CountablyMetacompactSpace ({fun _ ↦ ∞}ᶜ : Set (ℕ → OnePoint A)) := by
  intro _
  let F (n : ℕ) := {x : deleted A | ∀ i ∈ Iio n, x.val i = ∞}
  have hm : Antitone F := fun _ _ h _ hx i hi ↦ hx i (lt_of_lt_of_le hi h)
  have he : ⋂ n, F n = ∅ := eq_empty_iff_forall_notMem.mpr fun x hx ↦
    x.property (funext fun i ↦ mem_iInter.mp hx (i + 1) i (Nat.lt_succ_self _))
  obtain ⟨G, ho, hg, hempty⟩ := exists_open_supersets_of_countablyMetacompactSpace F
    (fun n ↦ closedLevel _) hm he
  obtain ⟨x, hx⟩ := common hA ho fun a n ↦ hg n fun _ hi ↦ ite_eq_right (ne_of_lt hi)
  exact eq_empty_iff_forall_notMem.mp hempty x (mem_iInter.mpr hx)

/-- Already the two closed levels supported at zero and at one have no
disjoint open neighbourhoods. -/
theorem not_normal (hA : 𝔠 < #A) :
    ¬NormalSpace ({fun _ ↦ ∞}ᶜ : Set (ℕ → OnePoint A)) := by
  intro _
  let L (n : ℕ) := {x : deleted A | ∀ i ∈ ({n}ᶜ : Set ℕ), x.val i = ∞}
  have hd : Disjoint (L 0) (L 1) := by
    refine disjoint_left.mpr fun x h₀ h₁ ↦ x.property (funext fun i ↦ ?_)
    by_cases h : i = 0
    · exact h₁ i (h ▸ zero_ne_one)
    exact h₀ i h
  obtain ⟨U, V, hu, hv, hU, hV, hdisj⟩ := normal_separation (closedLevel _) (closedLevel _) hd
  let G : ℕ → Set (deleted A)
    | 0 => U
    | 1 => V
    | _ + 2 => univ
  have ho : ∀ n, IsOpen (G n)
    | 0 => hu
    | 1 => hv
    | _ + 2 => isOpen_univ
  have hg (a : A) : ∀ n, spike a n ∈ G n
    | 0 => hU fun _ hi ↦ ite_eq_right hi
    | 1 => hV fun _ hi ↦ ite_eq_right hi
    | _ + 2 => mem_univ _
  obtain ⟨x, hx⟩ := common hA ho hg
  exact disjoint_left.mp hdisj (show x ∈ U from hx 0) (show x ∈ V from hx 1)

end FortPower

/-- A proper open dense inclusion in an Eberlein compactum for which the
subspace is neither countably metacompact nor normal. -/
theorem puncturedFortPower :
    EberleinCompactSpace (ℕ → FortTwoToC.Space) ∧
      ∃ s : Set (ℕ → FortTwoToC.Space), s ≠ Set.univ ∧ IsOpen s ∧ Dense s ∧
        ¬CountablyMetacompactSpace s ∧ ¬NormalSpace s := by
  let A := WithDiscreteTopology (Set ℝ)
  have hA : 𝔠 < #A := by
    rw [show #A = #(Set ℝ) from mk_congr (WithTopology.equiv _ _), mk_set, mk_real]
    exact cantor _
  have : EberleinCompactSpace (OnePoint A) := CompactHausdorff.fort_eberleinCompact
  refine ⟨CompactHausdorff.countablePower_eberleinCompact, _,
    compl_ne_univ.mpr (singleton_nonempty _), isClosed_singleton.isOpen_compl, ?_,
    FortPower.not_countablyMetacompact hA, FortPower.not_normal hA⟩
  apply dense_compl_singleton_iff_not_open.mpr
  intro ho
  obtain ⟨F, V, hv, hsub⟩ := isOpen_pi_iff.mp ho _ (mem_singleton _)
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset F
  let a : A := (WithTopology.equiv _ _).symm ∅
  have h : (FortPower.spike a n).val ∈ ({fun _ ↦ ∞} : Set (ℕ → OnePoint A)) := by
    refine hsub fun i hi ↦ ?_
    have he : i ≠ n := fun e ↦ hn (e ▸ hi)
    simp only [FortPower.spike, ite_eq_right he]
    exact (hv i hi).2
  exact (FortPower.spike a n).property h

end TopologyByExample.SubspaceExperiment
