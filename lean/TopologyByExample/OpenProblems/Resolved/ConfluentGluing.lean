/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.Theorems.Consolidated.DoubleMidset

/-!
# Gluing confluent maps along an end continuum

Let a continuum `Y` be the union of two subcontinua `H` and `K` such that the subcontinua of `H`
containing `H ∩ K` form a chain, and likewise for `K`. A map onto `Y` whose restrictions over `H`
and over `K` are confluent is confluent. The reason is that a subcontinuum of `Y` contained in
neither `H` nor `K` is the union of one component of its trace on `H` and one of its trace on
`K`. This is Problem 35 of the Houston Problem Book.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.ConfluentGluing

variable {Y : Type} [TopologicalSpace Y] [T2Space Y]

/-- Boundary bumping for a relatively open part of a subcontinuum. -/
private theorem bump {Q O : Set Y} (hQ : IsCompact Q) (hQc : IsConnected Q) (hO : IsOpen O)
    (hne : ¬ Q ⊆ O) {z : Y} (hzQ : z ∈ Q) (hzO : z ∈ O) :
    ∃ C ⊆ closure (Q ∩ O) ∩ Q, IsConnected C ∧ z ∈ C ∧ (C ∩ (Q \ O)).Nonempty := by
  have : CompactSpace Q := isCompact_iff_compactSpace.1 hQ
  have : ConnectedSpace Q := isConnected_iff_connectedSpace.1 hQc
  let U : Set Q := Subtype.val ⁻¹' O
  have hU : IsOpen U := hO.preimage continuous_subtypeVal
  have hUne : U ≠ univ := fun h ↦ hne fun y hy ↦ by
    have : (⟨y, hy⟩ : Q) ∈ U := h ▸ mem_univ _
    exact this
  have hz : (⟨z, hzQ⟩ : Q) ∈ closure U := subset_closure hzO
  obtain ⟨w, hw, hw'⟩ := DoubleMidset.boundary_bumping hU hUne hz
  refine ⟨Subtype.val '' connectedComponentIn (closure U) ⟨z, hzQ⟩, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    refine ⟨?_, y.property⟩
    have h1 := connectedComponentIn_subset _ _ hy
    have h2 := image_closure_subset_closure_image (continuous_subtypeVal (p := (· ∈ Q)))
      (mem_image_of_mem _ h1)
    refine closure_mono ?_ h2
    rintro _ ⟨u, hu, rfl⟩
    exact ⟨u.property, hu⟩
  · exact (isConnected_connectedComponentIn_iff.2 hz).image _ continuous_subtypeVal.continuousOn
  · exact ⟨_, mem_connectedComponentIn hz, rfl⟩
  · exact ⟨w, ⟨w, hw, rfl⟩, w.property, hw'.2⟩

omit [T2Space Y] in
private theorem isClosed_component {F : Set Y} (hF : IsClosed F) (z : Y) :
    IsClosed (connectedComponentIn F z) := by
  by_cases hz : z ∈ F
  · exact isClosed_of_closure_subset (isPreconnected_connectedComponentIn.closure
      |>.subset_connectedComponentIn (subset_closure (mem_connectedComponentIn hz))
        (closure_minimal (connectedComponentIn_subset _ _) hF))
  · rw [connectedComponentIn_eq_empty hz]; exact isClosed_empty

/-- The trace on `H` of a subcontinuum contained in neither `H` nor `K` has exactly one component
not contained in `H ∩ K`. -/
private theorem component {H K Q : Set Y} (hH : IsCompact H) (hK : IsCompact K)
    (hHK : H ∪ K = univ) (hE : IsConnected (H ∩ K))
    (chain : ∀ A B : Set Y, IsCompact A → IsConnected A → A ⊆ H → H ∩ K ⊆ A →
      IsCompact B → IsConnected B → B ⊆ H → H ∩ K ⊆ B → A ⊆ B ∨ B ⊆ A)
    (hQ : IsCompact Q) (hQc : IsConnected Q) (hQH : ¬ Q ⊆ H) (hQK : ¬ Q ⊆ K) :
    ∃ P ⊆ Q ∩ H, IsCompact P ∧ IsConnected P ∧ (P \ K).Nonempty ∧
      (∀ C ⊆ Q ∩ H, IsPreconnected C → (C ∩ P).Nonempty → C ⊆ P) ∧
      ∀ z ∈ Q ∩ H, z ∉ P → z ∈ K := by
  have meets : ∀ z ∈ Q ∩ H, (connectedComponentIn (Q ∩ H) z ∩ (H ∩ K)).Nonempty := by
    intro z hz
    by_cases hzK : z ∈ K
    · exact ⟨z, mem_connectedComponentIn hz, hz.2, hzK⟩
    obtain ⟨C, hC, hCc, hzC, w, hwC, hwQ, hwK⟩ := bump hQ hQc hK.isClosed.isOpen_compl
      (fun h ↦ hQH fun y hy ↦ (mem_union y H K).1 (hHK ▸ mem_univ y) |>.resolve_right (h hy))
      hz.1 hzK
    have hCH : C ⊆ Q ∩ H := by
      intro y hy
      refine ⟨(hC hy).2, ?_⟩
      refine closure_minimal (fun x hx ↦ ?_) hH.isClosed (hC hy).1
      exact ((mem_union x H K).1 (hHK ▸ mem_univ x)).resolve_right hx.2
    have h1 := hCc.isPreconnected.subset_connectedComponentIn hzC hCH
    exact ⟨w, h1 hwC, (hCH hwC).2, not_not.1 hwK⟩
  have comp : ∀ z, IsCompact (connectedComponentIn (Q ∩ H) z) := fun z ↦
    (hQ.inter hH).of_isClosed_subset (isClosed_component (hQ.inter hH).isClosed z)
      (connectedComponentIn_subset _ _)
  obtain ⟨p, hpQ, hpK⟩ := not_subset.1 hQK
  have hpH : p ∈ H := ((mem_union p H K).1 (hHK ▸ mem_univ p)).resolve_right hpK
  have hp : p ∈ Q ∩ H := ⟨hpQ, hpH⟩
  refine ⟨connectedComponentIn (Q ∩ H) p, connectedComponentIn_subset _ _, comp p,
    isConnected_connectedComponentIn_iff.2 hp, ⟨p, mem_connectedComponentIn hp, hpK⟩, ?_, ?_⟩
  · rintro C hC hCc ⟨w, hwC, hwP⟩
    rw [connectedComponentIn_eq hwP]
    exact hCc.subset_connectedComponentIn hwC hC
  · intro z hz hzP
    by_contra hzK
    have disj : Disjoint (connectedComponentIn (Q ∩ H) z) (connectedComponentIn (Q ∩ H) p) := by
      rw [Set.disjoint_left]
      intro w hw hw'
      apply hzP
      rw [connectedComponentIn_eq hw', ← connectedComponentIn_eq hw]
      exact mem_connectedComponentIn hz
    have hEc : IsCompact (H ∩ K) := hH.inter hK
    have big (x : Y) (hx : x ∈ Q ∩ H) :
        IsConnected (connectedComponentIn (Q ∩ H) x ∪ (H ∩ K)) :=
      IsConnected.union (meets x hx) (isConnected_connectedComponentIn_iff.2 hx) hE
    have sub (x : Y) : connectedComponentIn (Q ∩ H) x ∪ (H ∩ K) ⊆ H :=
      union_subset ((connectedComponentIn_subset _ _).trans inter_subset_right) inter_subset_left
    rcases chain _ _ ((comp z).union hEc) (big z hz) (sub z) subset_union_right
      ((comp p).union hEc) (big p hp) (sub p) subset_union_right with h | h
    · rcases h (Or.inl (mem_connectedComponentIn hz)) with h | h
      · exact hzP h
      · exact hzK h.2
    · rcases h (Or.inl (mem_connectedComponentIn hp)) with h | h
      · exact Set.disjoint_left.1 disj h (mem_connectedComponentIn hp)
      · exact hpK h.2

/-- A map whose restrictions over two subcontinua, meeting in an end continuum of both, are
confluent is confluent. -/
public theorem op4201 : HoustonAndNadlerContinua.IngramConfluentMapGluingEndContinuum := by
  intro X Y _ _ f H K hX hY hf hsurj hH _ hK _ hHK _ hE _ _ _ chainH chainK confH confK
  have : T2Space Y := hY.1.2.2.2
  refine ⟨hf, hsurj, fun Q hQ hQc _ x hx ↦ ?_⟩
  -- confluence over a subcontinuum of one of the two parts
  have over (L : Set Y) (hL : IsConfluentMap (fun x : ↥(f ⁻¹' L) ↦ (⟨f x.val, x.property⟩ : ↥L)))
      (P : Set Y) (hP : IsCompact P) (hPc : IsConnected P) (hPL : P ⊆ L) (u : X) (hu : f u ∈ P) :
      ∃ C ⊆ f ⁻¹' P, u ∈ C ∧ IsConnected C ∧ f '' C = P := by
    have hP' : IsCompact (Subtype.val ⁻¹' P : Set L) :=
      Topology.IsInducing.subtypeVal.isCompact_preimage_iff (by simpa using hPL) |>.2 hP
    have hPc' : IsConnected (Subtype.val ⁻¹' P : Set L) := by
      refine ⟨⟨⟨f u, hPL hu⟩, hu⟩, ?_⟩
      rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
        inter_eq_right.2 hPL]
      exact hPc.isPreconnected
    obtain ⟨C, hCP, huC, hCc, hC⟩ := hL.2.2 _ hP' hPc' hPc'.nonempty ⟨u, hPL hu⟩ hu
    refine ⟨Subtype.val '' C, ?_, ⟨_, huC, rfl⟩, hCc.image _ continuous_subtypeVal.continuousOn, ?_⟩
    · rintro _ ⟨c, hc, rfl⟩
      exact hCP hc
    · have := congrArg (image Subtype.val) hC
      rw [Subtype.image_preimage_coe, inter_eq_right.2 hPL] at this
      rw [← this, image_image, image_image]
  by_cases hQH : Q ⊆ H
  · obtain ⟨C, h1, h2, h3, h4⟩ := over H confH Q hQ hQc hQH x hx
    exact ⟨C, h1, h2, h3, h4⟩
  by_cases hQK : Q ⊆ K
  · obtain ⟨C, h1, h2, h3, h4⟩ := over K confK Q hQ hQc hQK x hx
    exact ⟨C, h1, h2, h3, h4⟩
  obtain ⟨P, hPQ, hP, hPc, hPne, hPmax, hPrest⟩ :=
    component hH hK hHK hE chainH hQ hQc hQH hQK
  obtain ⟨R, hRQ, hR, hRc, hRne, hRmax, hRrest⟩ :=
    component hK hH (by rwa [union_comm]) (by rwa [inter_comm])
      (by rw [inter_comm]; exact chainK) hQ hQc hQK hQH
  -- the two components cover `Q`
  have cover : Q ⊆ P ∪ R := by
    by_contra hcov
    obtain ⟨z, hzQ, hz⟩ := not_subset.1 hcov
    have rest : ∀ y ∈ Q ∩ (P ∪ R)ᶜ, y ∈ H ∩ K := by
      rintro y ⟨hyQ, hy⟩
      rw [mem_compl_iff, mem_union, not_or] at hy
      rcases (mem_union y H K).1 (hHK ▸ mem_univ y) with h | h
      · exact ⟨h, hPrest y ⟨hyQ, h⟩ hy.1⟩
      · exact ⟨hRrest y ⟨hyQ, h⟩ hy.2, h⟩
    obtain ⟨p, hpP, -⟩ := hPne
    obtain ⟨C, hC, hCc, hzC, w, hwC, -, hw⟩ := bump hQ hQc (hP.union hR).isClosed.isOpen_compl
      (fun h ↦ h (hPQ hpP).1 (Or.inl hpP)) hzQ hz
    have hCE : C ⊆ H ∩ K := fun y hy ↦
      closure_minimal rest (hH.inter hK).isClosed (hC hy).1
    rcases not_not.1 hw with hw | hw
    · exact hz (Or.inl (hPmax C (fun y hy ↦ ⟨(hC hy).2, (hCE hy).1⟩) hCc.isPreconnected
        ⟨w, hwC, hw⟩ hzC))
    · exact hz (Or.inr (hRmax C (fun y hy ↦ ⟨(hC hy).2, (hCE hy).2⟩) hCc.isPreconnected
        ⟨w, hwC, hw⟩ hzC))
  have hQPR : Q = P ∪ R := cover.antisymm (union_subset (hPQ.trans inter_subset_left)
    (hRQ.trans inter_subset_left))
  obtain ⟨y, -, hyP, hyR⟩ := isPreconnected_closed_iff.1 hQc.isPreconnected P R hP.isClosed
    hR.isClosed cover
    (by obtain ⟨p, hp, -⟩ := hPne; exact ⟨p, (hPQ hp).1, hp⟩)
    (by obtain ⟨p, hp, -⟩ := hRne; exact ⟨p, (hRQ hp).1, hp⟩)
  have finish (L M : Set Y) (P R : Set Y)
      (hL : IsConfluentMap (fun x : ↥(f ⁻¹' L) ↦ (⟨f x.val, x.property⟩ : ↥L)))
      (hM : IsConfluentMap (fun x : ↥(f ⁻¹' M) ↦ (⟨f x.val, x.property⟩ : ↥M)))
      (hP : IsCompact P) (hPc : IsConnected P) (hR : IsCompact R) (hRc : IsConnected R)
      (hPL : P ⊆ L) (hRM : R ⊆ M) (hyP : y ∈ P) (hyR : y ∈ R) (hxP : f x ∈ P) :
      ∃ C ⊆ f ⁻¹' (P ∪ R), x ∈ C ∧ IsConnected C ∧ f '' C = P ∪ R := by
    obtain ⟨A, hAP, hxA, hAc, hA⟩ := over L hL P hP hPc hPL x hxP
    obtain ⟨w, hwA, rfl⟩ := hA.symm ▸ hyP
    obtain ⟨B, hBR, hwB, hBc, hB⟩ := over M hM R hR hRc hRM w hyR
    exact ⟨A ∪ B, union_subset (hAP.trans (preimage_mono subset_union_left))
      (hBR.trans (preimage_mono subset_union_right)), Or.inl hxA,
      IsConnected.union ⟨w, hwA, hwB⟩ hAc hBc, by rw [image_union, hA, hB]⟩
  rw [hQPR]
  have hx' : f x ∈ P ∪ R := hQPR ▸ hx
  rcases hx' with hxP | hxR
  · obtain ⟨C, h1, h2, h3, h4⟩ := finish H K P R confH confK hP hPc hR hRc
      (hPQ.trans inter_subset_right) (hRQ.trans inter_subset_right) hyP hyR hxP
    exact ⟨C, h1, h2, h3, h4⟩
  · obtain ⟨C, h1, h2, h3, h4⟩ := finish K H R P confK confH hR hRc hP hPc
      (hRQ.trans inter_subset_right) (hPQ.trans inter_subset_right) hyR hyP hxR
    rw [union_comm] at h1 h4
    exact ⟨C, h1, h2, h3, h4⟩

end TopologyByExample.OpenProblems.Resolved.ConfluentGluing
