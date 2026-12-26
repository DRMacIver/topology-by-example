/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.CoverOnto
public import TopologyByExample.OpenProblems.Resolved.LieLift
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer069
import Mathlib.Analysis.Normed.Ring.Lemmas
import Mathlib.Topology.Algebra.Group.Quotient

/-!
# A locally compact group that is not a quotient of a locally compact minimal group

The universal covering group of `SL₂(ℝ)` is not a quotient of a locally compact minimal group.
Suppose that `M` is such a group, and let `P` be its identity component; it still maps onto the
covering group by an open homomorphism. By the structure theory of connected locally compact
groups and Levi's theorem for `sl₂`, the fourth power of the Weyl element lifts, for every
continuous representation of `P` in a complex Banach algebra, to an element killed by the
representation, and the lifts lie in one compact coset. By compactness some lift is killed by all
these representations. It is therefore central in `P`. Central elements of the identity component
of a locally compact minimal group generate relatively compact subgroups, whereas the fourth power
of the Weyl element does not.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology
open TopologyByExample.OpenProblems.Solutions.TbeOp0322
open TopologyByExample.OpenProblems.RecentProgress3Part1 (IsNssGroup)

namespace TopologyByExample.OpenProblems.Resolved.LieGroups

private theorem exists_control {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [LocallyCompactSpace G] (h : IsNssGroup G) :
    ∃ L : EscapeLength G, Nonempty (Flat.Control L) := by
  obtain ⟨L⟩ := exists_length weighted h
  exact ⟨L, Flat.control L (commBound_of_tests L (hasTests L))⟩

private theorem lift_triple {G G' : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [Group G'] [TopologicalSpace G'] [IsTopologicalGroup G'] [T2Space G']
    {L : EscapeLength G} (D : Flat.Control L) {L' : EscapeLength G'} {D' : Flat.Control L'} {f :
      G →* G'} (hf : Continuous f)
    (ho : IsOpenMap f) {H E F : Lie D'} (T : Levi.Triple H E F) :
    ∃ H₁ E₁ F₁ : Lie D, Levi.Triple H₁ E₁ F₁ ∧ f (weyl E₁ F₁ 1 ^ 4) = weyl E F 1 ^ 4 := by
  obtain ⟨H₁, E₁, F₁, T₁, -, hE, hF⟩ := Levi.exists_triple (Lie.map D D' hf) T
    (Lie.exists_lift hf ho E) (Lie.exists_lift hf ho F)
  refine ⟨H₁, E₁, F₁, T₁, ?_⟩
  have h1 (t : ℝ) : f (E₁ t) = E t := congrArg (fun X : Lie D' ↦ X t) hE
  have h2 (t : ℝ) : f (F₁ t) = F t := congrArg (fun X : Lie D' ↦ X t) hF
  simp only [weyl, map_pow, map_mul, h1, h2]

section Kernel

variable {P : Type} [Group P] [TopologicalSpace P] [IsTopologicalGroup P]
  {N : Subgroup P} [N.Normal] {A : Type} [NormedRing A] {ρ : P →* A}

omit [IsTopologicalGroup P] [N.Normal] in
private theorem isOpenMap_of_mk {X : Type} [TopologicalSpace X] {g : P ⧸ N → X}
    (h : IsOpenMap fun p : P ↦ g p) : IsOpenMap g := fun O hO ↦ by
  have h1 := h _ (hO.preimage QuotientGroup.continuous_mk)
  convert h1 using 1
  refine Subset.antisymm ?_ ?_
  · rintro _ ⟨a, ha, rfl⟩
    obtain ⟨p, rfl⟩ := QuotientGroup.mk_surjective a
    exact ⟨p, ha, rfl⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact ⟨p, hp, rfl⟩

omit [IsTopologicalGroup P] in
private theorem continuous_quotient_map {C : Subgroup P} [C.Normal] (h : C ≤ N) :
    Continuous (QuotientGroup.map C N (MonoidHom.id P) h) :=
  QuotientGroup.continuous_mk.quotient_lift _

private theorem isOpenMap_quotient_map {C : Subgroup P} [C.Normal] (h : C ≤ N) :
    IsOpenMap (QuotientGroup.map C N (MonoidHom.id P) h) := by
  refine isOpenMap_of_mk ?_
  exact QuotientGroup.isOpenMap_coe

omit [IsTopologicalGroup P] in
private theorem nss_quotient [NormedAlgebra ℝ A] (hN : IsNssGroup (P ⧸ N)) (hρ : Continuous ρ)
    {C : Subgroup P} [C.Normal] (hC : ∀ p, p ∈ C ↔ p ∈ N ∧ ρ p = 1) : IsNssGroup (P ⧸ C) := by
  obtain ⟨U, hU, h1, hs⟩ := hN
  have hCN : C ≤ N := fun p hp ↦ ((hC p).1 hp).1
  let ψ : P ⧸ C →* A := QuotientGroup.lift C ρ fun p hp ↦ ((hC p).1 hp).2
  have hψ : Continuous ψ := hρ.quotient_lift _
  refine ⟨QuotientGroup.map C N (MonoidHom.id P) hCN ⁻¹' U ∩ {g | ‖ψ g - 1‖ < 1 / 2},
    (hU.preimage (continuous_quotient_map hCN)).inter
      (isOpen_lt (hψ.sub continuous_const).norm continuous_const), ⟨?_, ?_⟩, fun H hH ↦ ?_⟩
  · rw [mem_preimage, map_one]
    exact h1
  · rw [mem_ofPred_eq, map_one, sub_self, norm_zero]
    norm_num
  · refine Subset.antisymm (fun g hg ↦ ?_) (singleton_subset_iff.2 H.one_mem)
    have h2 := hs (H.map (QuotientGroup.map C N (MonoidHom.id P) hCN)) (by
      rintro _ ⟨g, hg, rfl⟩
      exact (hH hg).1)
    have h3 : QuotientGroup.map C N (MonoidHom.id P) hCN g = 1 :=
      h2.subset (mem_image_of_mem _ hg)
    have h4 : ψ g = 1 := trivial_of_small_image (ψ.comp H.subtype) (fun x ↦ (hH x.property).2)
      ⟨g, hg⟩
    obtain ⟨p, rfl⟩ := QuotientGroup.mk_surjective g
    exact (QuotientGroup.eq_one_iff p).2 ((hC p).2 ⟨(QuotientGroup.eq_one_iff p).1 h3, h4⟩)

/-- For each representation, the fourth power of the Weyl element has a lift in its kernel. -/
private theorem exists_killed [LocallyCompactSpace P] [T2Space (P ⧸ N)]
    [NormedAlgebra ℂ A] [CompleteSpace A] (hc : IsClosed (N : Set P))
    (hN : IsNssGroup (P ⧸ N)) {L : EscapeLength (P ⧸ N)} {D : Flat.Control L} {H E F : Lie D}
    (T : Levi.Triple H E F) (hρ : Continuous ρ) :
    ∃ p : P, (p : P ⧸ N) = weyl E F 1 ^ 4 ∧ ρ p = 1 := by
  let : NormedAlgebra ℝ A := NormedAlgebra.restrictScalars ℝ ℂ A
  let C : Subgroup P :=
    { carrier := {p | p ∈ N ∧ ρ p = 1}
      one_mem' := ⟨N.one_mem, map_one ρ⟩
      mul_mem' := fun {a b} ha hb ↦ ⟨N.mul_mem ha.1 hb.1, by rw [map_mul, ha.2, hb.2, one_mul]⟩
      inv_mem' := fun {a} ha ↦ ⟨N.inv_mem ha.1, by
        have h : ρ (a * a⁻¹) = 1 := by rw [mul_inv_cancel, map_one]
        rwa [map_mul, ha.2, one_mul] at h⟩ }
  have hC (p : P) : p ∈ C ↔ p ∈ N ∧ ρ p = 1 := Iff.rfl
  have hCn : C.Normal := ⟨fun p hp g ↦ ⟨Subgroup.Normal.conj_mem p hp.1 g, by
    rw [map_mul, map_mul, hp.2, mul_one, ← map_mul, mul_inv_cancel, map_one]⟩⟩
  have hCc : IsClosed (C : Set P) := hc.inter (isClosed_eq hρ continuous_const)
  have hCN : C ≤ N := fun p hp ↦ hp.1
  have : T2Space (P ⧸ C) := inferInstance
  have hnss := nss_quotient hN hρ hC
  obtain ⟨L₁, ⟨D₁⟩⟩ := exists_control hnss
  obtain ⟨H₁, E₁, F₁, T₁, h1⟩ := lift_triple D₁ (continuous_quotient_map hCN)
    (isOpenMap_quotient_map hCN) T
  let ψ : P ⧸ C →* A := QuotientGroup.lift C ρ fun p hp ↦ hp.2
  have h2 := kills_weyl_fourth E₁.continuous F₁.continuous E₁.map_add F₁.map_add
    (Lie.weyl_mul T₁) ψ (hρ.quotient_lift _)
  obtain ⟨p, hp⟩ := QuotientGroup.mk_surjective (weyl E₁ F₁ 1 ^ 4)
  rw [← hp] at h1 h2
  exact ⟨p, h1, h2⟩

end Kernel

/-- An invisible lift of the fourth power of the Weyl element. -/
private theorem exists_invisible {P : Type} [Group P] [TopologicalSpace P] [IsTopologicalGroup P]
    [T2Space P] [LocallyCompactSpace P] [ConnectedSpace P] {q : P →* Cover} (hq : Continuous q)
    (ho : IsOpenMap q) : ∃ z : P, Invisible z ∧ q z = weyl Cover.x Cover.y 1 ^ 4 := by
  obtain ⟨V, hV, h1V, hVs⟩ := cover_nss
  obtain ⟨N, hn, hNc, hNV, hN⟩ := exists_nss_kernel weighted (q ⁻¹' V)
    ((hV.preimage hq).mem_nhds (by rwa [mem_preimage, map_one]))
  have hker (p : P) (hp : p ∈ N) : q p = 1 := by
    have h := hVs (N.map q) (by
      rintro _ ⟨p, hp, rfl⟩
      exact hNV hp)
    exact h.subset (mem_image_of_mem q hp)
  have hNcl : IsClosed (N : Set P) := hNc.isClosed
  have : T2Space (P ⧸ N) := inferInstance
  let f : P ⧸ N →* Cover := QuotientGroup.lift N q hker
  have hf : Continuous f := hq.quotient_lift _
  have hfo : IsOpenMap f := isOpenMap_of_mk ho
  obtain ⟨L', ⟨D'⟩⟩ := exists_control cover_nss
  obtain ⟨L, ⟨D⟩⟩ := exists_control hN
  obtain ⟨H, E, F, T, hw⟩ := lift_triple D hf hfo (cover_triple D')
  let S : Set (Set P) := {s | ∃ (A : Type) (_ : NormedRing A) (_ : NormedAlgebra ℂ A)
    (_ : CompleteSpace A) (ρ : P →* A), Continuous ρ ∧
      s = {p : P | (p : P ⧸ N) = weyl E F 1 ^ 4 ∧ ρ p = 1}}
  have hSne : S.Nonempty := ⟨_, ℂ, inferInstance, inferInstance, inferInstance, 1,
    continuous_const, rfl⟩
  have hcl : ∀ s ∈ S, IsClosed s := by
    rintro _ ⟨A, _, _, _, ρ, hρ, rfl⟩
    exact (isClosed_eq QuotientGroup.continuous_mk continuous_const).inter
      (isClosed_eq hρ continuous_const)
  obtain ⟨p₀, hp₀⟩ := QuotientGroup.mk_surjective (weyl E F 1 ^ 4)
  have hcomp : ∀ s ∈ S, IsCompact s := by
    intro s hs
    refine (hNc.image (continuous_const_mul p₀)).of_isClosed_subset (hcl s hs) ?_
    obtain ⟨A, _, _, _, ρ, hρ, rfl⟩ := hs
    rintro p ⟨hp, -⟩
    refine ⟨p₀⁻¹ * p, QuotientGroup.eq.1 (hp₀.trans hp.symm), mul_inv_cancel_left p₀ p⟩
  have hne : ∀ s ∈ S, s.Nonempty := by
    rintro _ ⟨A, _, _, _, ρ, hρ, rfl⟩
    exact exists_killed hNcl hN T hρ
  have hdir : DirectedOn (· ⊇ ·) S := by
    rintro _ ⟨A, _, _, _, ρ, hρ, rfl⟩ _ ⟨B, _, _, _, σ, hσ, rfl⟩
    refine ⟨{p : P | (p : P ⧸ N) = weyl E F 1 ^ 4 ∧ ρ.prod σ p = 1},
      ⟨A × B, inferInstance, inferInstance, inferInstance, ρ.prod σ, hρ.prodMk hσ, rfl⟩,
      fun p hp ↦ ⟨hp.1, congrArg Prod.fst hp.2⟩, fun p hp ↦ ⟨hp.1, congrArg Prod.snd hp.2⟩⟩
  have : Nonempty S := hSne.to_subtype
  obtain ⟨z, hz⟩ := IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
    hdir hne hcomp hcl
  refine ⟨z, fun A _ _ _ ρ hρ ↦ (hz {p : P | (p : P ⧸ N) = weyl E F 1 ^ 4 ∧ ρ p = 1}
    ⟨A, inferInstance, inferInstance, inferInstance, ρ, hρ, rfl⟩).2, ?_⟩
  have h1 : (z : P ⧸ N) = weyl E F 1 ^ 4 :=
    (hz _ ⟨ℂ, inferInstance, inferInstance, inferInstance, 1, continuous_const, rfl⟩).1
  have h2 : f (z : P ⧸ N) = q z := rfl
  rw [← h2, h1, hw]
  rfl

/-- The universal covering group of `SL₂(ℝ)` is not a quotient of a locally compact minimal
group. -/
public theorem op0888 :
    ¬ QagtPartQ3.DikranjanLocallyCompactGroupQuotientOfLocallyCompactMinimal := by
  intro h
  obtain ⟨M, _, _, q, hM, hlc, hq, ho, hs⟩ := h Cover inferInstance inferInstance inferInstance
  have hMg : IsTopologicalGroup M := hM.1
  have hMt : T2Space M := hM.2.1
  obtain ⟨-, h2⟩ := component_open hq ho hs
  have hcl : IsClosed (Subgroup.connectedComponentOfOne M : Set M) := isClosed_connectedComponent
  have h3 : LocallyCompactSpace (Subgroup.connectedComponentOfOne M) :=
    hcl.isClosedEmbedding_subtypeVal.locallyCompactSpace
  have h4 : ConnectedSpace (Subgroup.connectedComponentOfOne M) :=
    isConnected_iff_connectedSpace.1 isConnected_connectedComponent
  obtain ⟨z, hz, hqz⟩ := exists_invisible
    (q := q.comp (Subgroup.connectedComponentOfOne M).subtype)
    (hq.comp continuous_subtypeVal) h2
  have h5 := compact_zpowers_of_central hM (z : M) z.property fun m hm ↦
    congrArg Subtype.val (central_of_invisible z hz ⟨m, hm⟩)
  have h6 := h5.image hq
  refine coverPair.unbounded (h6.of_isClosed_subset isClosed_closure ?_)
  refine closure_minimal ?_ h6.isClosed
  rintro _ ⟨n, rfl⟩
  refine ⟨(z : M) ^ n, subset_closure ⟨n, rfl⟩, ?_⟩
  rw [map_zpow]
  exact congrArg (· ^ n) hqz

end TopologyByExample.OpenProblems.Resolved.LieGroups
