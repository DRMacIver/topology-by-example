/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiRemainder.Space
public import TopologyByExample.OpenProblems.Resolved.PsiRemainder.Construction
public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# A Ψ-space remainder of weight at most ℵ₁

Given CH, every nonempty compact Hausdorff space of weight at most ℵ₁
is homeomorphic to the Čech–Stone remainder of the Ψ-space of a MAD
family. The coordinates constructed on the integers extend to the
remainder and separate its points, since every continuous function on
the compactification is constant on their common fibres there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.PsiRemainder

open Set Filter Topology


open Cardinal CardinalCharacteristics Opit1SetTheoretic PsiSpace TopologicalSpace

variable {K : Type} {c : K → OmegaOne → unitInterval} {d : Frame}

private theorem mad [Nonempty K] (hd : Valid c d) (hm : ∀ X, Meets d X) :
    IsMADFamily d.sets := by
  refine ⟨?_, ⟨hd.inf, hd.ad⟩, ?_⟩
  · intro hf
    obtain ⟨p, hp, ha, _⟩ := hd.onto (Classical.arbitrary K)
    let D := {n | ∀ A ∈ d.sets, n ∉ A}
    have hD : D ∈ p := (eventually_all_finite hf).mpr fun A hA ↦
      Ultrafilter.compl_mem_iff_notMem.mpr (ha A hA)
    obtain ⟨A, hA, hi⟩ := hm D (hp.not_finite hD)
    obtain ⟨n, hn, hn'⟩ := hi.nonempty
    exact hn' A hA hn
  · intro S hS hs
    refine Subset.antisymm (fun B hB ↦ ?_) hs
    obtain ⟨A, hA, hi⟩ := hm B (hS.1 _ hB)
    have h : A = B := Classical.byContradiction fun h ↦ hi (hS.2 A (hs hA) B hB h)
    exact h ▸ hA

private theorem homeomorphic [TopologicalSpace K] [T2Space K]
    (he : IsEmbedding c) (hd : Valid c d) (hdec : ∀ f, Decided c d f)
    (hcoord : ∀ i, ∃ f, (i, f) ∈ d.coords) :
    Nonempty (Remainder d ≃ₜ K) := by
  have had : d.sets.Pairwise fun A B ↦ (A ∩ B).Finite := fun _ ha _ hb ↦ hd.ad _ ha _ hb
  have : T2Space (Space d) := PsiSpace.t2Space had
  have : ZeroDimensionalSpace (Space d) := PsiSpace.zeroDimensionalSpace had
  have : CompactSpace (Remainder d) := remainder_compact hd
  choose f hf using hcoord
  have hp (i) : Permitted d (f i) :=
    fun A ha p q hp hq hAp hAq ↦ hd.agrees A ha p q hp hq hAp hAq (i, f i) (hf i)
  choose H hH hval using fun i ↦ descend hd (hp i)
  let F (r : Remainder d) (i) := H i r.val
  have hF : Continuous F := continuous_pi fun i ↦ (hH i).comp continuous_subtypeVal
  have match_eq (p) (r : Remainder d) (x) (hr : projection d p = r.val)
      (hm : Matches c d p x) : F r = c x := by
    funext i
    change H i r.val = _
    rw [← hr, hval]
    exact hm (i, f i) (hf i)
  have represent (r : Remainder d) : ∃ p, projection d p = r.val ∧
      Free p ∧ Avoids d p ∧ ∃ x, Matches c d p x := by
    obtain ⟨p, hp⟩ := surjective_projection hd r.val
    obtain ⟨hu, ha⟩ := projection_iff.mp
      (show projection d p ∉ range stoneCechUnit by rw [hp]; exact r.prop)
    exact ⟨p, hp, hu, ha, hd.total p hu⟩
  have hex (r : Remainder d) : ∃ x, F r = c x := by
    obtain ⟨p, hp, _, _, x, hx⟩ := represent r
    exact ⟨x, match_eq p r x hp hx⟩
  choose g hg using hex
  have hgc : Continuous g := he.continuous_iff.mpr (by
    rwa [show c ∘ g = F from (funext hg).symm])
  have hsurj : Function.Surjective g := by
    intro x
    obtain ⟨p, hp, ha, hm⟩ := hd.onto x
    let r : Remainder d := ⟨projection d p, projection_iff.mpr ⟨hp, ha⟩⟩
    exact ⟨r, he.injective ((hg r).symm.trans (match_eq p r x rfl hm))⟩
  have rep (r : Remainder d) : ∃ p, projection d p = r.val ∧
      Free p ∧ Avoids d p ∧ Matches c d p (g r) := by
    obtain ⟨p, hp, hu, ha, x, hx⟩ := represent r
    have h : x = g r := he.injective ((match_eq p r x hp hx).symm.trans (hg r))
    exact ⟨p, hp, hu, ha, h ▸ hx⟩
  have hinj : Function.Injective g := by
    intro r s hrs
    apply Subtype.ext
    by_contra hn
    obtain ⟨G, hG, hne⟩ := separatesPoints_continuous_of_t35Space_Icc hn
    obtain ⟨p, hr, hp, ha, hx⟩ := rep r
    obtain ⟨q, hs, hq, hb, hy⟩ := rep s
    rw [hrs] at hx
    have h := hdec _ (pullback d hG) _ p q hp hq ha hb hx hy
    rw [pullback_value d hG, pullback_value d hG, hr, hs] at h
    exact hne h
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g ⟨hinj, hsurj⟩) hgc⟩

/-- CH gives a positive answer to Dow's question on Ψ-space remainders, TBE-OP-2111. -/
theorem of_ch (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : DowCompactWeightAlephOnePsiRemainder := by
  intro K t hn hc ht hw
  have hw' : Cardinals.weight K ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne]
    exact max_le aleph0_lt_aleph_one.le hw
  obtain ⟨c, he⟩ := UniversalSpaces.exists_isEmbedding_tychonoffCube hw'
  obtain ⟨d, hd, hm, hdec, hcoord⟩ := construction he.continuous ch
  let e : ℕ ⊕ d.sets ≃ Space d := {
    toFun := Sum.elim nat point
    invFun
      | nat n => Sum.inl n
      | point A => Sum.inr A
    left_inv := by intro x; cases x <;> rfl
    right_inv := by intro x; cases x <;> rfl }
  refine ⟨d.sets, Space d, inferInstance, e, mad hd hm, ?_, homeomorphic he hd hdec hcoord⟩
  intro U
  rw [PsiSpace.isOpen_iff]
  constructor
  · intro h A hA
    have hf := h A hA
    refine ⟨hf.toFinset, ?_⟩
    rintro _ ⟨_, ⟨n, hn, rfl⟩, rfl⟩
    by_contra h
    exact hn.2 (hf.mem_toFinset.mpr ⟨hn.1, h⟩)
  · intro h A hA
    obtain ⟨F, hF⟩ := h A hA
    apply F.finite_toSet.subset
    intro n hn
    by_contra h
    exact hn.2 (hF ⟨_, ⟨n, ⟨hn.1, h⟩, rfl⟩, rfl⟩)

end TopologyByExample.OpenProblems.Resolved.PsiRemainder
