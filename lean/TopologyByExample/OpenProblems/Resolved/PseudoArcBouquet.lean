/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Theorems.PolishSpacesClassic2

/-!
# A noncompact bouquet of pseudo-arcs with the fixed-point property

The first coordinate records the position on the current arm. The sequence
of remaining coordinates records the same position on that arm and the
basepoint elsewhere. Thus corresponding points away from the basepoint
on successive arms have a limit outside the space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace
open TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Resolved.PseudoArcBouquet

private noncomputable abbrev P := PseudoArcConstruction.Space

private def arm (a : P) (n : ℕ) (x : P) : P × (ℕ → P) :=
  (x, fun k ↦ if k = n then x else a)

private theorem arm_continuous (a : P) (n : ℕ) : Continuous (arm a n) := by
  refine continuous_id.prodMk (continuous_pi fun k ↦ ?_)
  by_cases h : k = n
  · simp only [ite_eq_left h]
    exact continuous_id
  · simp only [ite_eq_right h]
    exact continuous_const

private def bouquet (a : P) := ⋃ n, range (arm a n)

private theorem gdelta (a : P) : IsGδ (bouquet a) := by
  let O : Set (P × (ℕ → P)) := {p | p.2 ≠ fun _ ↦ a}
  let C (n : ℕ) : Set (P × (ℕ → P)) := {p | p.2 n = a} ∪ range (arm a n)
  have hO : IsOpen O := isOpen_compl_singleton.preimage continuous_snd
  have hC : IsClosed (⋂ n, C n) := isClosed_iInter fun n ↦
    (isClosed_eq ((continuous_apply n).comp continuous_snd) continuous_const).union
      (isCompact_range (arm_continuous a n)).isClosed
  have eq : bouquet a = (O ∪ {(a, fun _ ↦ a)}) ∩ ⋂ n, C n := by
    ext p
    constructor
    · intro hp
      obtain ⟨n, x, rfl⟩ := mem_iUnion.mp hp
      constructor
      · by_cases h : x = a
        · subst x
          exact Or.inr (by simp [arm])
        · exact Or.inl fun he ↦ h (by simpa [arm] using congrFun he n)
      · refine mem_iInter.mpr fun k ↦ ?_
        by_cases hk : k = n
        · subst k
          exact Or.inr ⟨x, rfl⟩
        · exact Or.inl (ite_eq_right hk)
    · rintro ⟨h | h, hc⟩
      · by_contra hn
        refine h (funext fun n ↦ ?_)
        exact (mem_iInter.mp hc n).resolve_right fun hm ↦ hn (mem_iUnion.mpr ⟨n, hm⟩)
      · obtain rfl := mem_singleton_iff.mp h
        exact mem_iUnion.mpr ⟨0, a, by simp [arm]⟩
  rw [eq]
  exact (hO.isGδ.union isClosed_singleton.isGδ).inter hC.isGδ

private def branch (a : P) (n : ℕ) (x : P) : bouquet a :=
  ⟨arm a n x, mem_iUnion.mpr ⟨n, x, rfl⟩⟩

private theorem branch_continuous (a : P) (n : ℕ) : Continuous (branch a n) :=
  (arm_continuous a n).subtype_mk _

private theorem fixed (a : P) : FixedPointProperty (bouquet a) := by
  refine ⟨fun f hf ↦ ?_⟩
  let o := branch a 0 a
  by_cases ho : f o = o
  · exact ⟨o, ho⟩
  obtain ⟨n, y, hy⟩ := mem_iUnion.mp (f o).property
  have base : branch a n a = o := Subtype.ext (by simp [branch, arm, o])
  have ha : y ≠ a := by
    rintro rfl
    exact ho ((Subtype.ext hy.symm).trans base)
  let proj := fun p : bouquet a ↦ p.val.2 n
  have hc : Continuous proj :=
    (continuous_apply n).comp (continuous_snd.comp continuous_subtypeVal)
  obtain ⟨x, hx⟩ := pseudoArc_fixedPointProperty.out (proj ∘ f ∘ branch a n)
    (hc.comp (hf.comp (branch_continuous a n)))
  change (f (branch a n x)).val.2 n = x at hx
  have hxa : x ≠ a := by
    rintro rfl
    rw [base, ← hy] at hx
    exact ha (by simpa [arm] using hx)
  refine ⟨branch a n x, Subtype.ext ?_⟩
  obtain ⟨k, z, hz⟩ := mem_iUnion.mp (f (branch a n x)).property
  rw [← hz] at hx ⊢
  by_cases hk : n = k
  · subst k
    have : z = x := by simpa [arm] using hx
    subst z
    rfl
  · exact (hxa (by simpa [arm, hk] using hx.symm)).elim

private theorem noncompact (a : P) : ¬ CompactSpace (bouquet a) := by
  intro h
  obtain ⟨b, hb⟩ := exists_ne a
  have ht : Tendsto (fun n ↦ arm a n b) atTop (𝓝 (b, fun _ ↦ a)) := by
    refine tendsto_const_nhds.prodMk_nhds (tendsto_pi_nhds.mpr fun k ↦
      tendsto_const_nhds.congr' ?_)
    filter_upwards [eventually_gt_atTop k] with n hn
    exact (ite_eq_right hn.ne).symm
  have hc := (isCompact_iff_compactSpace.mpr h).isClosed
  obtain ⟨n, x, hx⟩ := mem_iUnion.mp (hc.mem_of_tendsto ht
    (Eventually.of_forall fun n ↦ (branch a n b).property))
  have hxb : x = b := congrArg Prod.fst hx
  subst x
  exact hb (by simpa [arm] using congrFun (congrArg Prod.snd hx) n)

/-- TBE-OP-11599. The countably many compact arms form a noncompact Polish space. -/
public theorem proved : FrontierMined.PolishObstructionRowMUA11599 := by
  obtain ⟨a⟩ := (inferInstance : Nonempty P)
  refine ⟨bouquet a, inferInstance, (gdelta a).isCompletelyMetrizableSpace, inferInstance,
    ⟨?_⟩, fixed a, noncompact a, ?_⟩
  · intro x y h
    have ht := PseudoArcConstruction.totallyPathDisconnectedSpace
    refine Subtype.ext (Prod.ext (ht.eq_of_joined _ _
      (h.map (continuous_fst.comp continuous_subtypeVal))) (funext fun n ↦ ?_))
    exact ht.eq_of_joined _ _
      (h.map ((continuous_apply n).comp (continuous_snd.comp continuous_subtypeVal)))
  · have he : (univ : Set (bouquet a)) = ⋃ n, range (branch a n) := by
      refine (eq_univ_of_forall fun x ↦ ?_).symm
      obtain ⟨n, y, hy⟩ := mem_iUnion.mp x.property
      exact mem_iUnion.mpr ⟨n, y, Subtype.ext hy⟩
    exact ⟨he.symm ▸ isSigmaCompact_iUnion _ fun n ↦
      (isCompact_range (branch_continuous a n)).isSigmaCompact⟩

end TopologyByExample.OpenProblems.Resolved.PseudoArcBouquet
