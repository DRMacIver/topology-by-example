/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A countably compact space of perturbed threshold functions

At each height in the unit interval take the binary functions differing from
its initial segment indicator at most countably often. A sequence has only
countably many exceptional coordinates in total, and a cluster point can add
at most its own height. Projection onto the binary cube separates points.

The space is dense in the ambient product and realizes every countable
coordinate pattern at every height. In the separable ambient product the
closure of an open set depends on only countably many binary coordinates and
the height. Hence a clopen partition extends to the ambient product, where
it cannot split any vertical interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open TopologyByExample.OpenProblems.FrontierMined
open Set Filter Topology TopologicalSpace unitInterval Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PerturbedThresholdFunctions

private abbrev Ambient := I × (I → Bool)

private def bad (p : Ambient) : Set I :=
  {i | ¬ (p.2 i = true ↔ i < p.1)}

private def carrier : Set Ambient := {p | (bad p).Countable}

private theorem extend (p : Ambient) {S : Set I} (hs : S.Countable) :
    ∃ q : carrier, q.val.1 = p.1 ∧ EqOn q.val.2 p.2 S := by
  classical
  let g (i : I) := if i ∈ S then p.2 i else decide (i < p.1)
  refine ⟨⟨(p.1, g), hs.mono ?_⟩, rfl, fun i hi ↦ ite_eq_left hi⟩
  intro i hi
  by_contra hn
  exact hi (by simp [g, hn])

private theorem separate : TotallySeparatedSpace carrier := by
  have cmp (p q : carrier) (h : p.val.2 = q.val.2) : q.val.1 ≤ p.val.1 := by
    by_contra! hn
    apply UnitInterval.not_countable_Ioo hn
    have hc : (bad p.val ∪ bad q.val).Countable :=
      Set.Countable.union p.property q.property
    apply hc.mono
    intro i hi
    by_contra hbad
    have hp : p.val.2 i = true ↔ i < p.val.1 := by_contra fun he ↦ hbad (Or.inl he)
    have hq : q.val.2 i = true ↔ i < q.val.1 := by_contra fun he ↦ hbad (Or.inr he)
    exact hi.1.not_gt (hp.mp (h.symm ▸ hq.mpr hi.2))
  exact totallySeparatedSpace_of_injective (continuous_snd.comp continuous_subtypeVal)
    fun p q h ↦ Subtype.ext (Prod.ext (le_antisymm (cmp q p h.symm) (cmp p q h)) h)

private theorem compact : CountablyCompactSpace carrier := by
  apply isCountablyCompact_iff_countablyCompactSpace.mp
  refine IsCountablyCompact.of_seq_clusterPt fun x hx ↦ ?_
  obtain ⟨p, hp⟩ : ∃ p, MapClusterPt p atTop x := exists_clusterPt_of_compactSpace _
  let E := ⋃ n : ℕ, ⋃ (_ : x n ∈ carrier), bad (x n)
  have hE : E.Countable := countable_iUnion fun n ↦ countable_iUnion fun h ↦ h
  refine ⟨p, (hE.insert p.1).mono ?_, hp⟩
  intro i hi
  by_contra h
  have hne : i ≠ p.1 := fun he ↦ h (Or.inl he)
  have hi' : ∀ᶠ y in 𝓝 p, (y.2 i = p.2 i) ∧ (i < y.1 ↔ i < p.1) := by
    have he : ∀ᶠ y in 𝓝 p, y.2 i = p.2 i :=
      ((continuous_apply i).comp continuous_snd).continuousAt.eventually
        (show ∀ᶠ b in 𝓝 (p.2 i), b = p.2 i by simp [nhds_discrete])
    refine he.and ?_
    rcases hne.lt_or_gt with hl | hg
    · exact (continuous_fst.continuousAt.eventually (lt_mem_nhds hl)).mono
        fun _ hy ↦ iff_of_true hy hl
    · exact (continuous_fst.continuousAt.eventually (gt_mem_nhds hg)).mono
        fun _ hy ↦ iff_of_false (not_lt.mpr hy.le) hg.not_gt
  obtain ⟨n, ⟨he, hlt⟩, hn⟩ := ((hp.frequently hi').and_eventually hx).exists
  have hn' : i ∉ bad (x n) :=
    fun hb ↦ h (Or.inr (mem_iUnion₂.mpr ⟨n, hn, hb⟩))
  exact hi (by rw [← he, ← hlt]; exact not_not.mp hn')

private theorem finite_data {U : Set Ambient} (ho : IsOpen U) (p : Ambient) (hp : p ∈ U) :
    ∃ F : Finset I, ∀ q : Ambient, q.1 = p.1 → EqOn q.2 p.2 F → q ∈ U := by
  have h : IsOpen ((fun g ↦ (p.1, g)) ⁻¹' U) :=
    ho.preimage (continuous_const.prodMk continuous_id)
  obtain ⟨F, V, hv, hsub⟩ := isOpen_pi_iff.mp h p.2 hp
  refine ⟨F, fun ⟨t, g⟩ ht hg ↦ ?_⟩
  change t = p.1 at ht
  subst t
  apply hsub
  intro i hi
  exact (show g i = p.2 i from hg hi).symm ▸ (hv i hi).2

private theorem dense : Dense carrier := by
  rw [dense_iff_inter_open]
  rintro U ho ⟨p, hp⟩
  obtain ⟨F, hf⟩ := finite_data ho p hp
  obtain ⟨q, hq, he⟩ := extend p F.countable_toSet
  exact ⟨q.val, hf q.val hq he, q.property⟩

private theorem support {U : Set Ambient} (ho : IsOpen U) :
    ∃ S : Set I, S.Countable ∧ ∀ p q : Ambient, q.1 = p.1 → EqOn q.2 p.2 S →
      p ∈ closure U → q ∈ closure U := by
  classical
  obtain ⟨e⟩ : Nonempty (I ↪ ℕ → Bool) := (Cardinal.le_def _ _).mp (by
    rw [← power_def, mk_bool, mk_nat, two_power_aleph0, mk_unitInterval])
  have : SeparableSpace (I → Bool) :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Ambient
  choose F hf using fun p : ↥(U ∩ D) ↦ finite_data ho p.val p.property.1
  have : Countable ↥(U ∩ D) := (hc.mono inter_subset_right).to_subtype
  let S := ⋃ p, (F p : Set I)
  refine ⟨S, countable_iUnion fun p ↦ (F p).countable_toSet, fun p q ht he hp ↦ ?_⟩
  let r (x : Ambient) : Ambient := (x.1, fun i ↦ if i ∈ S then x.2 i else q.2 i)
  have hr : Continuous r := by
    refine continuous_fst.prodMk (continuous_pi fun i ↦ ?_)
    by_cases hi : i ∈ S
    · simp only [hi, ↓reduceIte]
      exact (continuous_apply i).comp continuous_snd
    · simp only [hi, ↓reduceIte]
      exact continuous_const
  have hfix : r p = q := by
    refine Prod.ext ht.symm (funext fun i ↦ ?_)
    by_cases hi : i ∈ S
    · exact (ite_eq_left hi).trans (he hi).symm
    · exact ite_eq_right hi
  have hm : MapsTo r (U ∩ D) U := by
    intro x hx
    apply hf ⟨x, hx⟩ (r x) rfl
    intro i hi
    exact ite_eq_left (show i ∈ S from mem_iUnion.mpr ⟨⟨x, hx⟩, hi⟩)
  rw [← hfix]
  exact hm.closure hr (closure_minimal (hd.open_subset_closure_inter ho) isClosed_closure hp)

private theorem extend_clopen (A : Set carrier) (ha : IsClopen A) :
    ∃ C : Set Ambient, IsClopen C ∧ ∀ x : carrier, x.val ∈ C ↔ x ∈ A := by
  obtain ⟨U, hu, hU⟩ := isOpen_induced_iff.mp ha.2
  obtain ⟨V, hv, hV⟩ := isOpen_induced_iff.mp ha.compl.2
  have aux (x : carrier) : (x.val ∈ closure U ↔ x ∈ A) ∧
      (x.val ∈ closure V ↔ x ∉ A) := by
    have lift (B : Set carrier) (hb : IsClosed B) (O : Set Ambient) (ho : IsOpen O)
        (h : Subtype.val ⁻¹' O = B) : x.val ∈ closure O ↔ x ∈ B := by
      refine ⟨fun hx ↦ ?_, fun hxb ↦ subset_closure (show x ∈ Subtype.val ⁻¹' O from h ▸ hxb)⟩
      rw [← hb.closure_eq, IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← h,
        Subtype.image_preimage_coe, inter_comm carrier]
      exact closure_minimal (dense.open_subset_closure_inter ho) isClosed_closure hx
    exact ⟨lift _ ha.1 U hu hU, lift _ ha.compl.1 V hv hV⟩
  obtain ⟨S, hs, hS⟩ := support hu
  obtain ⟨T, ht, hT⟩ := support hv
  have hcomp : (closure U)ᶜ = closure V := by
    ext p
    obtain ⟨q, he, hq⟩ := extend p (hs.union ht)
    have h₁ : p ∈ closure U ↔ q.val ∈ closure U :=
      ⟨hS _ _ he (hq.mono subset_union_left), hS _ _ he.symm (hq.symm.mono subset_union_left)⟩
    have h₂ : p ∈ closure V ↔ q.val ∈ closure V :=
      ⟨hT _ _ he (hq.mono subset_union_right), hT _ _ he.symm (hq.symm.mono subset_union_right)⟩
    rw [mem_compl_iff, h₁, h₂, (aux q).1, (aux q).2]
  exact ⟨closure U, ⟨isClosed_closure, isClosed_compl_iff.mp (hcomp ▸ isClosed_closure)⟩,
    fun x ↦ (aux x).1⟩

private theorem not_zero : ¬ZeroDimensionalSpace carrier := by
  intro _
  let x : carrier := ⟨(0, fun _ ↦ false), countable_empty.mono fun i hi ↦
    hi (iff_of_false (by simp) (not_lt.mpr unitInterval.nonneg'))⟩
  obtain ⟨A, ha, hx, hsub⟩ := exists_isClopen_mem_of_isOpen
    ((isOpen_compl_singleton (x := (1 : I))).preimage
      (continuous_fst.comp continuous_subtypeVal)) (show x ∈ _ from zero_ne_one)
  obtain ⟨C, hc, he⟩ := extend_clopen A ha
  let f (t : I) : Ambient := (t, fun _ ↦ false)
  have hf : Continuous f := continuous_id.prodMk continuous_const
  have hall := (hc.preimage hf).eq_univ ⟨0, (he x).mpr hx⟩
  obtain ⟨S, hs, hS⟩ := support hc.2
  obtain ⟨q, ht, hq⟩ := extend (f 1) hs
  have hm : f 1 ∈ C := show (1 : I) ∈ f ⁻¹' C from hall ▸ mem_univ _
  have hn := hS _ _ ht hq (subset_closure hm)
  rw [hc.1.closure_eq] at hn
  exact hsub ((he q).mp hn) ht

/-- A ZFC example for TBE-OP-5182. -/
public theorem op5182 :
    OtherPropertiesRowMUA4x041CompletelyRegularAndTotallyDisconnectedAndNotZeH267D00 :=
  let := separate
  ⟨carrier, inferInstance, inferInstance, compact, inferInstance, not_zero⟩

assert_standard_axioms op5182

end TopologyByExample.OpenProblems.Resolved.PerturbedThresholdFunctions
