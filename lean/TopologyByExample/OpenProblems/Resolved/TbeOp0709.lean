/-
Copyright (c) 2026 David R. MacIver, 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import all TopologyByExample.Theorems.PolishSpacesPseudoArc

/-!
# An invertible chainable continuum which is not the pseudo-arc

Take a countable dense orbit `D` in the pseudo-arc `P` under a countable group of
self-homeomorphisms which compresses every nonempty open set's complement into that set,
and replace each point of `D` by an arc on which nearby oscillations accumulate. The
oscillations over different points agree asymptotically, so the group lifts. They are
chosen in finite stages so that the result stays chainable.

* Compression in the pseudo-arc follows from Bing's matching of chains.
* The finite extension argument is an induction on the total height of the arcs. The
  inductive step uses that the top of an arc is an endpoint of the continuum with that
  arc shortened (Bing's endpoint theorem, which needs nesting only at that one point).

The endpoint unfolding argument below is a pointwise adaptation of
`TopologyByExample.Theorems.PolishSpacesPseudoArc` (copyright David R. MacIver; written by
Gemini under the direction of David R. MacIver, and generalised by Codex under the direction
of Lucas Wiman).

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample TopologyByExample.PseudoArcChains TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0709

/-! ### Bing's endpoint theorem at a single point -/

section Endpoint

variable {X : Type*} [MetricSpace X]

/-- All subcontinua through `p` are comparable. -/
private def NestedAt {X : Type*} [TopologicalSpace X] (p : X) : Prop :=
  ∀ A B : Set X, IsCompact A → IsPreconnected A → IsCompact B → IsPreconnected B →
    p ∈ A → p ∈ B → A ⊆ B ∨ B ⊆ A

private theorem unfold_prefix_ind [CompactSpace X] [ConnectedSpace X] (p : X)
    (hNest : NestedAt p) :
    ∀ (m : ℕ) (E : TautCoverChain X), 3 ≤ E.length → m < E.length - 1 →
      E.tipLast.Nonempty →
      ∀ (K : Set X), IsCompact K → IsPreconnected K → p ∈ K →
        (K ⊆ ⋃ (i : Fin E.length), ⋃ (_ : i.val ≤ m), E.link i) →
        (K ∩ E.tipZero).Nonempty →
        ∃ (F : TautCoverChain X) (hF2 : 2 ≤ F.length),
          (∀ ε, E.HasMesh ε → F.HasMesh ε) ∧
          p ∈ F.link ⟨0, by omega⟩ ∧
          (∀ y ∈ E.tipLast, ∀ r : Fin F.length, y ∈ F.link r → r.val = F.length - 1) ∧
          E.tipLast ⊆ F.tipLast := by
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro E hE hm hWM K hKc hKconn hpK hKsub hKW₀
    by_cases hp0 : p ∈ E.link ⟨0, by omega⟩
    · refine ⟨E, by omega, fun _ h ↦ h, hp0, fun y hy r hyr ↦ ?_, Subset.rfl⟩
      by_contra hne
      have := r.isLt
      exact hy (mem_iUnion₂.mpr ⟨r, by omega, hyr⟩)
    · have hW₀ : E.tipZero.Nonempty := hKW₀.mono inter_subset_right
      have hV₀_sub : E.tipZero ⊆ E.link ⟨0, by omega⟩ \ {p} := fun x hx ↦
        ⟨E.tipZero_subset_link_zero hx, fun hxp ↦ hp0 (mem_singleton_iff.mp hxp ▸
          E.tipZero_subset_link_zero hx)⟩
      obtain ⟨V₀, hV₀o, hW₀V₀, hclV₀⟩ := exists_open_closure_subset E.isClosed_tipZero
        ((E.isOpen_link ⟨0, by omega⟩).sdiff isClosed_singleton) hV₀_sub
      have hclV₀_E0 : closure V₀ ⊆ E.link ⟨0, by omega⟩ := hclV₀.trans sdiff_subset
      have hpV₀c : p ∈ V₀ᶜ := fun hpV₀ ↦ (hclV₀ (subset_closure hpV₀)).2 rfl
      let Z := connectedComponentIn V₀ᶜ p
      have hZc : IsCompact Z :=
        (isClosed_connectedComponentIn_of_isClosed hV₀o.isClosed_compl p).isCompact
      have hZK : Z ⊆ K := by
        rcases hNest Z K hZc isPreconnected_connectedComponentIn hKc hKconn
            (mem_connectedComponentIn hpV₀c) hpK with h1 | h2
        · exact h1
        · exfalso
          obtain ⟨w, hwK, hwW₀⟩ := hKW₀
          exact connectedComponentIn_subset V₀ᶜ p (h2 hwK) (hW₀V₀ hwW₀)
      have hm1 : 1 ≤ m := by
        obtain ⟨ip, hipm, hpip⟩ := mem_iUnion₂.mp (hKsub hpK)
        have hip0 : ip.val ≠ 0 := fun h ↦ hp0 ((Fin.ext h : ip = ⟨0, by omega⟩) ▸ hpip)
        omega
      have hZ_in_m : Z ⊆ ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ m), E.link i := by
        intro z hz
        obtain ⟨i, him, hzi⟩ := mem_iUnion₂.mp (hKsub (hZK hz))
        by_cases hi1 : 1 ≤ i.val
        · exact mem_iUnion₂.mpr ⟨i, ⟨hi1, him⟩, hzi⟩
        · have hi0 : i = ⟨0, by omega⟩ := Fin.ext (by dsimp only; omega)
          have hnot0 : z ∉ E.tipZero := fun h ↦ connectedComponentIn_subset V₀ᶜ p hz (hW₀V₀ h)
          rw [TautCoverChain.tipZero, mem_compl_iff, not_not] at hnot0
          obtain ⟨j, hj1, hzj⟩ := mem_iUnion₂.mp hnot0
          have h0j := (E.inter_nonempty ⟨0, by omega⟩ j).mp ⟨z, hi0 ▸ hzi, hzj⟩
          exact mem_iUnion₂.mpr ⟨j, ⟨hj1, by omega⟩, hzj⟩
      classical
      let S : Finset ℕ := (Finset.Icc 1 m).filter (fun k ↦
        Z ⊆ ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ k), E.link i)
      have hmS : m ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨hm1, le_rfl⟩, hZ_in_m⟩
      let k := S.min' ⟨m, hmS⟩
      obtain ⟨hkIcc, hZsub⟩ := Finset.mem_filter.mp (Finset.min'_mem S ⟨m, hmS⟩)
      obtain ⟨hk1, hkm⟩ := Finset.mem_Icc.mp hkIcc
      have hZmin : 2 ≤ k → ¬(Z ⊆ ⋃ (i : Fin E.length),
          ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ k - 1), E.link i) := fun hk2 hsub ↦ by
        have hk1S : k - 1 ∈ S := Finset.mem_filter.mpr
          ⟨Finset.mem_Icc.mpr ⟨by omega, by omega⟩, hsub⟩
        have hle : k ≤ k - 1 := Finset.min'_le S (k - 1) hk1S
        omega
      obtain ⟨E', hE'len, hE'mesh, hE'excl, hE'tip, hE'Zsub, hE'k1, hE'k2⟩ :=
        E.unfold_at_zero hE hW₀ hWM hV₀o hW₀V₀ hclV₀_E0 hpV₀c hk1 (by omega) hZsub hZmin
      by_cases hk1' : k = 1
      · exact ⟨E', by omega, hE'mesh, hE'k1 hk1', hE'excl, hE'tip⟩
      · obtain ⟨F, hF2, hFmesh, hpF, hFexcl, hFtip⟩ :=
          ih (k - 1) (by omega) E' (by omega) (by omega) (hWM.mono hE'tip)
            Z hZc isPreconnected_connectedComponentIn (mem_connectedComponentIn hpV₀c)
            hE'Zsub (hE'k2 (by omega))
        exact ⟨F, hF2, fun ε hε ↦ hFmesh ε (hE'mesh ε hε), hpF,
          fun y hy ↦ hFexcl y (hE'tip hy), hE'tip.trans hFtip⟩

private theorem unfold_from_disjoint_tip' [CompactSpace X] [ConnectedSpace X] {p : X}
    (hNest : NestedAt p) (E : TautCoverChain X)
    (hE : 3 ≤ E.length) (hW₀ : E.tipZero.Nonempty) (hWM : E.tipLast.Nonempty)
    {V₀ V_M : Set X} (hV₀o : IsOpen V₀) (hW₀V₀ : E.tipZero ⊆ V₀)
    (hclV₀ : closure V₀ ⊆ E.link ⟨0, by omega⟩)
    (hW_MV : E.tipLast ⊆ V_M)
    (hpV₀c : p ∈ V₀ᶜ) (hdisj : connectedComponentIn V₀ᶜ p ⊆ V_Mᶜ) :
    ∃ (F : TautCoverChain X) (hF2 : 2 ≤ F.length),
      (∀ ε, E.HasMesh ε → F.HasMesh ε) ∧
      p ∈ F.link ⟨0, by omega⟩ ∧
      (∀ y ∈ E.tipLast, ∀ r : Fin F.length, y ∈ F.link r → r.val = F.length - 1) ∧
      E.tipLast ⊆ F.tipLast := by
  let M := E.length - 1
  let Z := connectedComponentIn V₀ᶜ p
  have hZc : IsCompact Z :=
    (isClosed_connectedComponentIn_of_isClosed hV₀o.isClosed_compl p).isCompact
  have hZ_in : Z ⊆ ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ M - 1), E.link i := by
    intro z hz
    have hz_notM : z ∉ E.tipLast := fun h ↦ hdisj hz (hW_MV h)
    rw [TautCoverChain.tipLast, mem_compl_iff, not_not] at hz_notM
    obtain ⟨i, hiM, hzi⟩ := mem_iUnion₂.mp hz_notM
    by_cases hi1 : 1 ≤ i.val
    · exact mem_iUnion₂.mpr ⟨i, ⟨hi1, by omega⟩, hzi⟩
    · have hi0 : i = ⟨0, by omega⟩ := Fin.ext (by dsimp only; omega)
      have hz_not0 : z ∉ E.tipZero := fun h ↦ connectedComponentIn_subset V₀ᶜ p hz (hW₀V₀ h)
      rw [TautCoverChain.tipZero, mem_compl_iff, not_not] at hz_not0
      obtain ⟨j, hj1, hzj⟩ := mem_iUnion₂.mp hz_not0
      have h0j := (E.inter_nonempty ⟨0, by omega⟩ j).mp ⟨z, hi0 ▸ hzi, hzj⟩
      exact mem_iUnion₂.mpr ⟨j, ⟨hj1, by omega⟩, hzj⟩
  classical
  let S : Finset ℕ := (Finset.Icc 1 (M - 1)).filter (fun k ↦
    Z ⊆ ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ k), E.link i)
  have hMS : M - 1 ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨by omega, le_rfl⟩, hZ_in⟩
  let k := S.min' ⟨M - 1, hMS⟩
  obtain ⟨hkIcc, hZsub⟩ := Finset.mem_filter.mp (Finset.min'_mem S ⟨M - 1, hMS⟩)
  obtain ⟨hk1, hkM⟩ := Finset.mem_Icc.mp hkIcc
  have hZmin : 2 ≤ k → ¬(Z ⊆ ⋃ (i : Fin E.length),
      ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ k - 1), E.link i) := fun hk2 hsub ↦ by
    have hk1S : k - 1 ∈ S := Finset.mem_filter.mpr
      ⟨Finset.mem_Icc.mpr ⟨by omega, by omega⟩, hsub⟩
    have hle : k ≤ k - 1 := Finset.min'_le S (k - 1) hk1S
    omega
  obtain ⟨E', hE'len, hE'mesh, hE'excl, hE'tip, hE'Zsub, hE'k1, hE'k2⟩ :=
    E.unfold_at_zero hE hW₀ hWM hV₀o hW₀V₀ hclV₀ hpV₀c hk1 (by omega) hZsub hZmin
  by_cases hk1' : k = 1
  · exact ⟨E', by omega, hE'mesh, hE'k1 hk1', hE'excl, hE'tip⟩
  · obtain ⟨F, hF2, hFmesh, hpF, hFexcl, hFtip⟩ :=
      unfold_prefix_ind p hNest (k - 1) E' (by omega) (by omega) (hWM.mono hE'tip)
        Z hZc isPreconnected_connectedComponentIn (mem_connectedComponentIn hpV₀c)
        hE'Zsub (hE'k2 (by omega))
    exact ⟨F, hF2, fun ε hε ↦ hFmesh ε (hE'mesh ε hε), hpF,
      fun y hy ↦ hFexcl y (hE'tip hy), hE'tip.trans hFtip⟩

private theorem exists_chain_start_at [CompactSpace X] [ConnectedSpace X] [Nontrivial X] {p : X}
    (hNest : NestedAt p) (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (C : TautCoverChain X),
      2 ≤ C.length ∧ C.HasMesh ε ∧
      (∀ s : Fin C.length, p ∈ C.link s → s.val = 0) ∧
      C.tipLast.Nonempty := by
  obtain ⟨q₀, hq₀p⟩ := exists_ne p
  let ε' := min ε (dist p q₀ / 2)
  have hε' : 0 < ε' := lt_min hε (half_pos (dist_pos.mpr hq₀p.symm))
  obtain ⟨E0, hE0mesh⟩ := hfine _ hε'
  have hproper : ∀ i : Fin E0.length, E0.link i ≠ univ := fun i h ↦ by
    have hlt := hE0mesh i p (h ▸ mem_univ p) q₀ (h ▸ mem_univ q₀)
    have hle : ε' ≤ dist p q₀ / 2 := min_le_right _ _
    linarith [dist_pos.mpr hq₀p.symm]
  obtain ⟨E, hE2, hEmesh', hW₀, hWM⟩ := E0.trim_ends _ rfl hproper
  have hEmesh : E.HasMesh ε := fun i x hx y hy ↦
    (hEmesh' ε' hE0mesh i x hx y hy).trans_le (min_le_left _ _)
  have finish : ∀ F : TautCoverChain X, (hF2 : 2 ≤ F.length) →
      F.HasMesh ε → p ∈ F.link ⟨0, by omega⟩ → F.tipLast.Nonempty →
      ∃ C : TautCoverChain X, 2 ≤ C.length ∧ C.HasMesh ε ∧
        (∀ s : Fin C.length, p ∈ C.link s → s.val = 0) ∧ C.tipLast.Nonempty := by
    intro F hF2 hFmesh hpF hFtip
    obtain ⟨C, hClen, hCsub, _, hCexcl⟩ := F.make_exclusive_zero hF2 hpF
    refine ⟨C, by omega, fun i x hx y hy ↦ hFmesh ⟨i.val, by have := i.isLt; omega⟩ x
      (hCsub i hx) y (hCsub i hy), hCexcl, ?_⟩
    obtain ⟨y, hy⟩ := hFtip
    refine ⟨y, ?_⟩
    rw [TautCoverChain.tipLast, mem_compl_iff]
    intro hmem
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp hmem
    exact hy (mem_iUnion₂.mpr
      ⟨⟨i.val, by have := i.isLt; omega⟩, by dsimp only; omega, hCsub i hyi⟩)
  by_cases hp0 : p ∈ E.link ⟨0, by omega⟩
  · exact finish E hE2 hEmesh hp0 hWM
  · by_cases hpM : p ∈ E.link ⟨E.length - 1, by omega⟩
    · have hrev_len : E.rev.length = E.length := rfl
      refine finish E.rev (by omega) (TautCoverChain.rev_hasMesh hEmesh) ?_ (by rwa [E.tipLast_rev])
      simpa only [TautCoverChain.rev, tsub_zero] using hpM
    · have hE3 : 3 ≤ E.length := by
        obtain ⟨i, hi⟩ := E.exists_mem p
        have h0 : i.val ≠ 0 := fun h ↦ hp0 ((Fin.ext h : i = ⟨0, by omega⟩) ▸ hi)
        have hl : i.val ≠ E.length - 1 :=
          fun h ↦ hpM ((Fin.ext h : i = ⟨E.length - 1, by omega⟩) ▸ hi)
        have := i.isLt; omega
      obtain ⟨V₀, hV₀o, hW₀V₀, hclV₀⟩ := exists_open_closure_subset E.isClosed_tipZero
        ((E.isOpen_link ⟨0, by omega⟩).sdiff isClosed_singleton)
        (fun x hx ↦ ⟨E.tipZero_subset_link_zero hx, fun hxp ↦ by
          have hx0 := E.tipZero_subset_link_zero hx
          rw [mem_singleton_iff.mp hxp] at hx0; exact hp0 hx0⟩)
      obtain ⟨V_M, hVMo, hWMVM, hclVM⟩ := exists_open_closure_subset E.isClosed_tipLast
        ((E.isOpen_link ⟨E.length - 1, by omega⟩).sdiff isClosed_singleton)
        (fun x hx ↦ ⟨E.tipLast_subset_link_last hx, fun hxp ↦ by
          have hxl := E.tipLast_subset_link_last hx
          rw [mem_singleton_iff.mp hxp] at hxl; exact hpM hxl⟩)
      have hpV₀c : p ∈ V₀ᶜ := fun h ↦ (hclV₀ (subset_closure h)).2 rfl
      have hpVMc : p ∈ V_Mᶜ := fun h ↦ (hclVM (subset_closure h)).2 rfl
      let A := connectedComponentIn V₀ᶜ p
      let B := connectedComponentIn V_Mᶜ p
      rcases hNest A B
          (isClosed_connectedComponentIn_of_isClosed hV₀o.isClosed_compl p).isCompact
          isPreconnected_connectedComponentIn
          (isClosed_connectedComponentIn_of_isClosed hVMo.isClosed_compl p).isCompact
          isPreconnected_connectedComponentIn
          (mem_connectedComponentIn hpV₀c) (mem_connectedComponentIn hpVMc) with hAB | hBA
      · obtain ⟨F, hF2, hFmesh, hpF, _, hFtip⟩ := unfold_from_disjoint_tip'
          hNest E hE3 hW₀ hWM hV₀o hW₀V₀
          (hclV₀.trans sdiff_subset) hWMVM hpV₀c (hAB.trans (connectedComponentIn_subset V_Mᶜ p))
        exact finish F hF2 (hFmesh ε hEmesh) hpF (hWM.mono hFtip)
      · have hrev_len : E.rev.length = E.length := rfl
        have hErev_cl : closure V_M ⊆ E.rev.link ⟨0, by omega⟩ := by
          simpa only [TautCoverChain.rev, tsub_zero] using hclVM.trans sdiff_subset
        obtain ⟨F, hF2, hFmesh, hpF, _, hFtip⟩ := unfold_from_disjoint_tip'
          hNest E.rev (by omega) (by rwa [E.tipZero_rev])
          (by rwa [E.tipLast_rev]) hVMo (by rwa [E.tipZero_rev]) hErev_cl
          (by rwa [E.tipLast_rev]) hpVMc (hBA.trans (connectedComponentIn_subset V₀ᶜ p))
        exact finish F hF2 (hFmesh ε (TautCoverChain.rev_hasMesh hEmesh)) hpF
          ((by rwa [E.tipLast_rev] : E.rev.tipLast.Nonempty).mono hFtip)

end Endpoint

/-! ### Small-fibre real functions and chains -/

/-- There are real functions with arbitrarily small fibres. -/
private def Snake (X : Type*) [MetricSpace X] : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ f : X → ℝ, Continuous f ∧ ∀ x y, f x = f y → dist x y < ε

private theorem exists_modulus {X Y : Type*} [MetricSpace X] [CompactSpace X] [MetricSpace Y]
    {f : X → Y} (hf : Continuous f) {ε : ℝ} (h : ∀ x y, f x = f y → dist x y < ε) :
    ∃ δ > 0, ∀ x y, dist (f x) (f y) < δ → dist x y < ε := by
  have hK : IsCompact {p : X × X | ε ≤ dist p.1 p.2} :=
    (isClosed_le continuous_const continuous_dist).isCompact
  have hg : Continuous fun p : X × X ↦ dist (f p.1) (f p.2) :=
    (hf.comp continuous_fst).dist (hf.comp continuous_snd)
  have hpos : ∀ p ∈ {p : X × X | ε ≤ dist p.1 p.2}, 0 < dist (f p.1) (f p.2) := by
    intro p hp
    exact dist_pos.mpr fun he ↦ (h _ _ he).not_ge hp
  obtain ⟨δ, hδ, hle⟩ := hK.exists_forall_le' hg.continuousOn hpos
  refine ⟨δ, hδ, fun x y hxy ↦ ?_⟩
  by_contra hc
  exact (hle (x, y) (not_lt.mp hc)).not_gt hxy

private theorem exists_tautChain_of_snake {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] (hS : Snake X) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : TautCoverChain X, C.HasMesh ε := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  have hε' : 0 < min ε (dist a b) := lt_min hε (dist_pos.mpr hab)
  obtain ⟨f, hf, hfib⟩ := hS _ hε'
  obtain ⟨δ, hδ, hmod⟩ := exists_modulus hf hfib
  obtain ⟨u, -, hu⟩ := isCompact_univ.exists_isMinOn univ_nonempty hf.continuousOn
  obtain ⟨v, -, hv⟩ := isCompact_univ.exists_isMaxOn univ_nonempty hf.continuousOn
  set lo := f u with hlo
  set hi := f v with hhi
  have hlow : ∀ x, lo ≤ f x := fun x ↦ isMinOn_iff.mp hu x (mem_univ x)
  have hhigh : ∀ x, f x ≤ hi := fun x ↦ isMaxOn_iff.mp hv x (mem_univ x)
  have hlohi : lo < hi := by
    refine lt_of_le_of_ne (hlow v) fun he ↦ ?_
    have hfab : f a = f b := by
      have h1 := hlow a; have h2 := hhigh a; have h3 := hlow b; have h4 := hhigh b
      linarith
    exact (hfib a b hfab).not_ge (min_le_right _ _)
  have hrange : ∀ t, lo ≤ t → t ≤ hi → ∃ x, f x = t := fun t h1 h2 ↦
    intermediate_value_univ u v hf ⟨h1, h2⟩
  obtain ⟨N, hN⟩ := exists_nat_gt (2 * (hi - lo) / δ)
  have hNpos : (0 : ℝ) < N := lt_trans (by have := sub_pos.mpr hlohi; positivity) hN
  have hN0 : 0 < N := by exact_mod_cast hNpos
  set η := (hi - lo) / N with hη
  have hηpos : 0 < η := div_pos (sub_pos.mpr hlohi) hNpos
  have hNη : (N : ℝ) * η = hi - lo := by rw [hη]; field_simp
  have hηδ : 2 * η < δ := by
    have h1 : 2 * (hi - lo) < N * δ := (div_lt_iff₀ hδ).mp hN
    have h2 : (N : ℝ) * (2 * η) < N * δ := by
      calc (N : ℝ) * (2 * η) = 2 * (N * η) := by ring
        _ = 2 * (hi - lo) := by rw [hNη]
        _ < N * δ := h1
    exact lt_of_mul_lt_mul_left h2 hNpos.le
  let I : ℕ → Set ℝ := fun k ↦ Ioo (lo + (k - 1 / 4) * η) (lo + (k + 5 / 4) * η)
  have hmeet : ∀ i j : ℕ, i < N → j < N → i ≤ j + 1 → j ≤ i + 1 →
      ∃ x, f x ∈ I i ∧ f x ∈ I j := by
    have key : ∀ i j : ℕ, j < N → i ≤ j → j ≤ i + 1 → ∃ x, f x ∈ I i ∧ f x ∈ I j := by
      intro i j hj hij hji
      set t : ℝ := if i = j then (i : ℝ) + 1 / 2 else (j : ℝ) with ht
      have htb : (i : ℝ) - 1 / 4 < t ∧ t < i + 5 / 4 ∧ (j : ℝ) - 1 / 4 < t ∧ t < j + 5 / 4 ∧
          0 ≤ t ∧ t ≤ N := by
        have hjN : (j : ℝ) + 1 ≤ N := by exact_mod_cast hj
        have hi0 : (0 : ℝ) ≤ i := Nat.cast_nonneg _
        have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg _
        by_cases h : i = j
        · rw [ht, ite_eq_left (h), h]
          refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith
        · have hj' : j = i + 1 := by omega
          have hjr : (j : ℝ) = i + 1 := by exact_mod_cast hj'
          rw [ht, ite_eq_right (h)]
          refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith
      obtain ⟨h1, h2, h3, h4, h5, h6⟩ := htb
      obtain ⟨x, hx⟩ := hrange (lo + t * η) (le_add_of_nonneg_right (mul_nonneg h5 hηpos.le)) (by
        have := mul_le_mul_of_nonneg_right h6 hηpos.le
        linarith)
      have mono : ∀ u v : ℝ, u < v → lo + u * η < lo + v * η := fun u v h ↦ by
        have := mul_lt_mul_of_pos_right h hηpos
        linarith
      exact ⟨x, hx ▸ ⟨mono _ _ h1, mono _ _ h2⟩, hx ▸ ⟨mono _ _ h3, mono _ _ h4⟩⟩
    intro i j hi' hj' h1 h2
    rcases le_total i j with h | h
    · exact key i j hj' h h2
    · obtain ⟨x, hx, hx'⟩ := key j i hi' h h1
      exact ⟨x, hx', hx⟩
  have htaut : ∀ i j : Fin N, (closure (f ⁻¹' I i.val) ∩ closure (f ⁻¹' I j.val)).Nonempty →
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1 := by
    have hcl : ∀ k : ℕ, closure (f ⁻¹' I k) ⊆
        f ⁻¹' Icc (lo + (k - 1 / 4) * η) (lo + (k + 5 / 4) * η) := fun k ↦
      closure_minimal (preimage_mono Ioo_subset_Icc_self) (isClosed_Icc.preimage hf)
    have key : ∀ i j : ℕ, i + 2 ≤ j → ∀ x, x ∈ closure (f ⁻¹' I i) →
        x ∈ closure (f ⁻¹' I j) → False := by
      intro i j hij x hi' hj'
      have h1 := (hcl i hi').2
      have h2 := (hcl j hj').1
      have h3 : (i : ℝ) + 2 ≤ j := by exact_mod_cast hij
      have h4 := mul_le_mul_of_nonneg_right h3 hηpos.le
      linarith
    rintro i j ⟨x, hxi, hxj⟩
    constructor
    · by_contra h
      exact key j.val i.val (by omega) x hxj hxi
    · by_contra h
      exact key i.val j.val (by omega) x hxi hxj
  let C : TautCoverChain X :=
    { length := N
      length_pos := hN0
      link := fun k ↦ f ⁻¹' I k.val
      isOpen_link := fun _ ↦ isOpen_Ioo.preimage hf
      inter_nonempty := fun i j ↦ by
        constructor
        · rintro ⟨x, hxi, hxj⟩
          exact htaut i j ⟨x, subset_closure hxi, subset_closure hxj⟩
        · rintro ⟨h1, h2⟩
          exact hmeet i.val j.val i.isLt j.isLt h1 h2
      cover := fun x _ ↦ by
        set s := (f x - lo) / η with hs
        have hs0 : 0 ≤ s := div_nonneg (sub_nonneg.mpr (hlow x)) hηpos.le
        have hsη : f x = lo + s * η := by rw [hs]; field_simp; ring
        have hsN : s ≤ N := by
          rw [hs, div_le_iff₀ hηpos, hNη]
          exact sub_le_sub_right (hhigh x) _
        have hk : min ⌊s⌋₊ (N - 1) < N := by omega
        refine mem_iUnion.mpr ⟨⟨min ⌊s⌋₊ (N - 1), hk⟩, ?_⟩
        have h1 : ((min ⌊s⌋₊ (N - 1) : ℕ) : ℝ) ≤ s :=
          (Nat.cast_le.mpr (min_le_left _ _)).trans (Nat.floor_le hs0)
        have h2 : s ≤ ((min ⌊s⌋₊ (N - 1) : ℕ) : ℝ) + 1 := by
          rcases le_total ⌊s⌋₊ (N - 1) with h | h
          · rw [min_eq_left h]; exact (Nat.lt_floor_add_one s).le
          · rw [min_eq_right h]
            have : ((N - 1 : ℕ) : ℝ) + 1 = N := by exact_mod_cast (show N - 1 + 1 = N by omega)
            linarith
        change f x ∈ I _
        rw [hsη]
        constructor
        · have := mul_lt_mul_of_pos_right
            (show ((min ⌊s⌋₊ (N - 1) : ℕ) : ℝ) - 1 / 4 < s by linarith) hηpos
          linarith
        · have := mul_lt_mul_of_pos_right
            (show s < ((min ⌊s⌋₊ (N - 1) : ℕ) : ℝ) + 5 / 4 by linarith) hηpos
          linarith
      taut := htaut }
  refine ⟨C, fun i x hx y hy ↦ ?_⟩
  refine (hmod x y ?_).trans_le (min_le_left _ _)
  have h1 : f x ∈ I i.val := hx
  have h2 : f y ∈ I i.val := hy
  rw [Real.dist_eq, abs_lt]
  have e : lo + ((i.val : ℝ) + 5 / 4) * η - (lo + ((i.val : ℝ) - 1 / 4) * η) = 3 / 2 * η := by ring
  constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]

private theorem exists_map_of_chain {X : Type*} [MetricSpace X] (C : TautCoverChain X)
    (hC : 2 ≤ C.length) {ε : ℝ} (hmesh : C.HasMesh ε) {e z : X}
    (he : ∀ s, e ∈ C.link s → s.val = 0) (hz : ∀ s, z ∈ C.link s → s.val = C.length - 1) :
    ∃ q : X → ℝ, Continuous q ∧ q e = 0 ∧ (∀ x, 0 ≤ q x) ∧
      ∀ x y, q x = q y → dist x y < 3 * ε := by
  classical
  have hez : e ≠ z := by
    rintro rfl
    obtain ⟨s, hs⟩ := C.exists_mem e
    have h1 := he s hs
    have h2 := hz s hs
    omega
  have hcompl : ∀ i : Fin C.length, (C.link i)ᶜ.Nonempty := by
    intro i
    by_cases hi : i.val = 0
    · exact ⟨z, fun h ↦ by have := hz i h; omega⟩
    · exact ⟨e, fun h ↦ hi (he i h)⟩
  let w : Fin C.length → X → ℝ := fun i x ↦
    Metric.infDist x (C.link i)ᶜ * (if i.val = 0 then 1 else dist x e)
  have hwc : ∀ i, Continuous (w i) := by
    intro i
    refine (Metric.continuous_infDist_pt _).mul ?_
    split_ifs
    · exact continuous_const
    · exact continuous_id.dist continuous_const
  have hw0 : ∀ i x, 0 ≤ w i x := by
    intro i x
    refine mul_nonneg Metric.infDist_nonneg ?_
    split_ifs
    · exact zero_le_one
    · exact dist_nonneg
  have hwmem : ∀ i x, 0 < w i x → x ∈ C.link i := by
    intro i x h
    by_contra hx
    have : w i x = 0 := by
      simp only [w, Metric.infDist_zero_of_mem (show x ∈ (C.link i)ᶜ from hx), zero_mul]
    linarith
  have hwpos : ∀ i x, x ∈ C.link i → (i.val = 0 ∨ x ≠ e) → 0 < w i x := by
    intro i x hx h
    have h1 : 0 < Metric.infDist x (C.link i)ᶜ :=
      ((C.isOpen_link i).isClosed_compl.notMem_iff_infDist_pos (hcompl i)).mp
        (fun h ↦ h hx)
    refine mul_pos h1 ?_
    split_ifs with h0
    · exact zero_lt_one
    · exact dist_pos.mpr (h.resolve_left h0)
  have hsome : ∀ x, ∃ i, 0 < w i x := by
    intro x
    by_cases hxe : x = e
    · obtain ⟨i, hi⟩ := C.exists_mem x
      exact ⟨i, hwpos i x hi (Or.inl (he i (hxe ▸ hi)))⟩
    · obtain ⟨i, hi⟩ := C.exists_mem x
      exact ⟨i, hwpos i x hi (Or.inr hxe)⟩
  have hD : ∀ x, 0 < ∑ i, w i x := by
    intro x
    obtain ⟨i, hi⟩ := hsome x
    exact Finset.sum_pos' (fun j _ ↦ hw0 j x) ⟨i, Finset.mem_univ _, hi⟩
  let q : X → ℝ := fun x ↦ (∑ i, (i.val : ℝ) * w i x) / ∑ i, w i x
  have hqc : Continuous q := by
    refine Continuous.div ?_ ?_ fun x ↦ (hD x).ne'
    · exact continuous_finsetSum _ fun i _ ↦ continuous_const.mul (hwc i)
    · exact continuous_finsetSum _ fun i _ ↦ hwc i
  have hqe : q e = 0 := by
    have : ∑ i, (i.val : ℝ) * w i e = 0 := by
      refine Finset.sum_eq_zero fun i _ ↦ ?_
      by_cases hi : i.val = 0
      · simp [hi]
      · simp [w, hi]
    simp only [q, this, zero_div]
  have hq0 : ∀ x, 0 ≤ q x := fun x ↦
    div_nonneg (Finset.sum_nonneg fun i _ ↦ mul_nonneg (Nat.cast_nonneg _) (hw0 i x)) (hD x).le
  have hnear : ∀ x, ∀ i, 0 < w i x → (i.val : ℝ) - 1 ≤ q x ∧ q x ≤ (i.val : ℝ) + 1 := by
    intro x i hi
    have hj : ∀ j, 0 ≤ ((j.val : ℝ) - ((i.val : ℝ) - 1)) * w j x ∧
        0 ≤ (((i.val : ℝ) + 1) - (j.val : ℝ)) * w j x := by
      intro j
      rcases (hw0 j x).lt_or_eq with h | h
      · have h' := (C.inter_nonempty i j).mp ⟨x, hwmem i x hi, hwmem j x h⟩
        have h1 : (i.val : ℝ) ≤ j.val + 1 := by exact_mod_cast h'.1
        have h2 : (j.val : ℝ) ≤ i.val + 1 := by exact_mod_cast h'.2
        exact ⟨mul_nonneg (by linarith) h.le, mul_nonneg (by linarith) h.le⟩
      · simp [← h]
    have h1 := Finset.sum_nonneg fun j (_ : j ∈ Finset.univ) ↦ (hj j).1
    have h2 := Finset.sum_nonneg fun j (_ : j ∈ Finset.univ) ↦ (hj j).2
    simp only [sub_mul (b := (i.val : ℝ) - 1), Finset.sum_sub_distrib, ← Finset.mul_sum] at h1
    simp only [sub_mul (a := (i.val : ℝ) + 1), Finset.sum_sub_distrib, ← Finset.mul_sum] at h2
    constructor
    · rw [le_div_iff₀ (hD x)]; linarith
    · rw [div_le_iff₀ (hD x)]; linarith
  refine ⟨q, hqc, hqe, hq0, fun x y hxy ↦ ?_⟩
  obtain ⟨i, hi⟩ := hsome x
  obtain ⟨j, hj⟩ := hsome y
  have h1 := hnear x i hi
  have h2 := hnear y j hj
  have hij : i.val ≤ j.val + 2 := by
    have : (i.val : ℝ) ≤ j.val + 2 := by linarith
    exact_mod_cast this
  have hji : j.val ≤ i.val + 2 := by
    have : (j.val : ℝ) ≤ i.val + 2 := by linarith
    exact_mod_cast this
  have hx := hwmem i x hi
  have hy := hwmem j y hj
  have hε : 0 < ε := by
    obtain ⟨k, hk⟩ := C.exists_mem e
    simpa using hmesh k e hk e hk
  have hadj : ∀ a b : Fin C.length, a.val ≤ b.val + 1 → b.val ≤ a.val + 1 →
      ∀ u ∈ C.link a, ∀ v ∈ C.link b, dist u v < 2 * ε := by
    intro a b h h' u hu v hv
    obtain ⟨t, hta, htb⟩ := (C.inter_nonempty a b).mpr ⟨h, h'⟩
    have d1 := hmesh a u hu t hta
    have d2 := hmesh b t htb v hv
    linarith [dist_triangle u t v]
  by_cases hclose : i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1
  · have := hadj i j hclose.1 hclose.2 x hx y hy
    linarith
  · have hmid : (i.val + j.val) / 2 < C.length := by
      have := i.isLt; have := j.isLt; omega
    let k : Fin C.length := ⟨(i.val + j.val) / 2, hmid⟩
    have hk : k.val = (i.val + j.val) / 2 := rfl
    obtain ⟨t, hti, htk⟩ := (C.inter_nonempty i k).mpr ⟨by omega, by omega⟩
    have d1 := hmesh i x hx t hti
    have d2 := hadj k j (by omega) (by omega) t htk y hy
    linarith [dist_triangle x t y]

private theorem exists_endpoint_map {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] (hS : Snake X) {e : X} (hN : NestedAt e)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ q : X → ℝ, Continuous q ∧ q e = 0 ∧ (∀ x, 0 ≤ q x) ∧
      ∀ x y, q x = q y → dist x y < ε := by
  obtain ⟨C, hC, hmesh, he, z, hz⟩ := exists_chain_start_at hN
    (fun δ hδ ↦ exists_tautChain_of_snake hS hδ) (show 0 < ε / 3 by positivity)
  have hz' : ∀ s, z ∈ C.link s → s.val = C.length - 1 := by
    intro s hs
    by_contra hne
    have := s.isLt
    exact hz (mem_iUnion₂.mpr ⟨s, by omega, hs⟩)
  obtain ⟨q, h1, h2, h3, h4⟩ := exists_map_of_chain C hC hmesh he hz'
  refine ⟨q, h1, h2, h3, fun x y hxy ↦ ?_⟩
  have := h4 x y hxy
  linarith

/-! ### The pseudo-arc -/

local notation "P" => TopologyByExample.PseudoArcConstruction.Space

private theorem snake_pseudoArc : Snake P := by
  intro ε hε
  have hind := pseudoArc_indecomposable
  obtain ⟨p⟩ : Nonempty P := inferInstance
  obtain ⟨q, hq⟩ : ∃ q, q ∉ composant p := by
    by_contra h
    push Not at h
    exact hind.composant_ne_univ p (eq_univ_of_forall h)
  obtain ⟨C, hC, hmesh, hp, hq'⟩ := endpoints_of_nested PseudoArcConstruction.hasNestedSubcontinua
    (fun _ h ↦ exists_stageChain_hasMesh h) hq (show 0 < ε / 3 by positivity)
  obtain ⟨f, h1, -, -, h4⟩ := exists_map_of_chain C hC hmesh hp hq'
  refine ⟨f, h1, fun x y hxy ↦ ?_⟩
  have := h4 x y hxy
  linarith

/-- The pseudo-arc is invertible: the complement of any nonempty open set maps into it. -/
private theorem exists_compression {V : Set P} (hVo : IsOpen V) (hV : V.Nonempty) :
    ∃ g : P ≃ₜ P, ∀ x, x ∉ V → g x ∈ V := by
  by_cases hVu : V = univ
  · exact ⟨Homeomorph.refl P, fun x hx ↦ absurd (hVu ▸ mem_univ x) hx⟩
  have hind := pseudoArc_indecomposable
  have hfine : ∀ ε > 0, ∃ C : TautCoverChain P, C.HasMesh ε :=
    fun _ h ↦ exists_stageChain_hasMesh h
  obtain ⟨x₀, hx₀⟩ := hV
  obtain ⟨y, hy⟩ : ∃ y, y ∉ V := by
    by_contra h
    push Not at h
    exact hVu (eq_univ_of_forall h)
  obtain ⟨ρ, hρ, hball⟩ := Metric.isOpen_iff.mp hVo x₀ hx₀
  obtain ⟨q, hq⟩ : ∃ q, q ∉ composant x₀ := by
    by_contra h
    push Not at h
    exact hind.composant_ne_univ x₀ (eq_univ_of_forall h)
  obtain ⟨q', hq'V, hq'⟩ := (dense_composant q).inter_open_nonempty V hVo ⟨x₀, hx₀⟩
  have hpq : q' ∉ composant x₀ := fun h ↦
    hq (hind.mem_composant_trans h (mem_composant_symm hq'))
  obtain ⟨ρ', hρ', hball'⟩ := Metric.isOpen_iff.mp hVo q' hq'V
  obtain ⟨D₀, hD2, hDmesh, hDp, hDq⟩ := endpoints_of_nested
    PseudoArcConstruction.hasNestedSubcontinua hfine hpq (lt_min hρ hρ')
  have hfirst : ∀ s : Fin D₀.length, s.val = 0 → D₀.link s ⊆ V := by
    intro s hs z hz
    obtain ⟨t, ht⟩ := D₀.exists_mem x₀
    have hts : t = s := Fin.ext (by rw [hDp t ht, hs])
    refine hball ?_
    exact (hDmesh s z hz x₀ (hts ▸ ht)).trans_le (min_le_left _ _)
  have hlast : ∀ s : Fin D₀.length, s.val = D₀.length - 1 → D₀.link s ⊆ V := by
    intro s hs z hz
    obtain ⟨t, ht⟩ := D₀.exists_mem q'
    have hts : t = s := Fin.ext (by rw [hDq t ht, hs])
    refine hball' ?_
    exact (hDmesh s z hz q' (hts ▸ ht)).trans_le (min_le_right _ _)
  set n := D₀.length with hn
  set μ := ρ / (n + 2) with hμ
  have hμpos : 0 < μ := by positivity
  obtain ⟨C, hC2, hCmesh, hCp, hCq⟩ := endpoints_of_nested
    PseudoArcConstruction.hasNestedSubcontinua hfine hpq hμpos
  have hwalkdist : ∀ (d : ℕ) (i j : Fin C.length), (j.val = i.val + d ∨ i.val = j.val + d) →
      ∀ u ∈ C.link i, ∀ v ∈ C.link j, dist u v < (d + 1) * μ := by
    intro d
    induction d with
    | zero =>
      intro i j h u hu v hv
      have : i = j := Fin.ext (by omega)
      have := hCmesh i u hu v (this ▸ hv)
      simpa using this
    | succ d ih =>
      intro i j h u hu v hv
      have hk : ∃ k : Fin C.length, (k.val = i.val + d ∨ i.val = k.val + d) ∧
          k.val ≤ j.val + 1 ∧ j.val ≤ k.val + 1 := by
        have := i.isLt; have := j.isLt
        rcases h with h | h
        · exact ⟨⟨i.val + d, by omega⟩, Or.inl rfl, by dsimp only; omega, by dsimp only; omega⟩
        · exact ⟨⟨j.val + 1, by omega⟩, Or.inr (by dsimp only; omega), by dsimp only; omega,
            by dsimp only; omega⟩
      obtain ⟨k, hk, hk1, hk2⟩ := hk
      obtain ⟨t, htk, htj⟩ := (C.inter_nonempty k j).mpr ⟨hk1, hk2⟩
      have d1 := ih i k hk u hu t htk
      have d2 := hCmesh j t htj v hv
      have := dist_triangle u t v
      push_cast
      linarith
  obtain ⟨i₀, hi₀⟩ := C.exists_mem x₀
  obtain ⟨i₁, hi₁⟩ := C.exists_mem y
  have hnμ : ((n : ℝ) + 2) * μ = ρ := by rw [hμ]; field_simp
  have hfar : i₀.val + n ≤ i₁.val ∨ i₁.val + n ≤ i₀.val := by
    by_contra h
    rw [not_or, not_le, not_le] at h
    have key : ∀ d : ℕ, d < n → (i₁.val = i₀.val + d ∨ i₀.val = i₁.val + d) → False := by
      intro d hd hdd
      have h1 := hwalkdist d i₀ i₁ hdd x₀ hi₀ y hi₁
      have h2 : ((d : ℝ) + 1) * μ ≤ ρ := by
        rw [← hnμ]
        exact mul_le_mul_of_nonneg_right (by exact_mod_cast (show d + 1 ≤ n + 2 by omega))
          hμpos.le
      exact hy (hball (Metric.mem_ball'.mpr (h1.trans_le h2)))
    rcases le_total i₀.val i₁.val with hle | hle
    · exact key (i₁.val - i₀.val) (by omega) (Or.inl (by omega))
    · exact key (i₀.val - i₁.val) (by omega) (Or.inr (by omega))
  obtain ⟨α, hα, hαV⟩ : ∃ α : ℕ, α + n ≤ C.length ∧
      ∀ j : Fin C.length, α ≤ j.val → j.val < α + n → C.link j ⊆ V := by
    have hnear : ∀ j : Fin C.length, (j.val ≤ i₀.val + (n - 1) ∧ i₀.val ≤ j.val + (n - 1)) →
        C.link j ⊆ V := by
      intro j hj z hz
      have key : ∀ d : ℕ, d ≤ n - 1 → (j.val = i₀.val + d ∨ i₀.val = j.val + d) →
          dist x₀ z < ρ := by
        intro d hd hdd
        refine (hwalkdist d i₀ j hdd x₀ hi₀ z hz).trans_le ?_
        rw [← hnμ]
        exact mul_le_mul_of_nonneg_right (by exact_mod_cast (show d + 1 ≤ n + 2 by omega))
          hμpos.le
      refine hball (Metric.mem_ball'.mpr ?_)
      rcases le_total i₀.val j.val with hle | hle
      · exact key (j.val - i₀.val) (by omega) (Or.inl (by omega))
      · exact key (i₀.val - j.val) (by omega) (Or.inr (by omega))
    have := i₀.isLt; have := i₁.isLt
    rcases hfar with h | h
    · exact ⟨i₀.val, by omega, fun j h1 h2 ↦ hnear j ⟨by omega, by omega⟩⟩
    · exact ⟨i₀.val + 1 - n, by omega, fun j h1 h2 ↦ hnear j ⟨by omega, by omega⟩⟩
  let f : Fin C.length → Fin D₀.length := fun j ↦ ⟨min (j.val - α) (n - 1), by omega⟩
  have hfm : Monotone f := fun a b hab ↦ by
    have : a.val ≤ b.val := hab
    change min (a.val - α) (n - 1) ≤ min (b.val - α) (n - 1)
    omega
  have hfw : IsWalk f := fun i hi ↦ by dsimp only [f]; omega
  obtain ⟨D, hDlen, hD'p, hD'q, hDsub⟩ := D₀.exists_monotone_subdivision hD2 hDp hDq hC2 f
    hfm hfw (by dsimp only [f]; omega) (by dsimp only [f]; omega)
  obtain ⟨g, -, -, hg⟩ := homeomorph_matching_chains PseudoArcConstruction.hasNestedSubcontinua
    hfine hpq hpq C D hC2 hDlen.symm hCp hCq hD'p hD'q
  refine ⟨g, fun x hx ↦ ?_⟩
  obtain ⟨i, hxi, hgi⟩ := hg x
  have hi : ¬(α ≤ i.val ∧ i.val < α + n) := fun h ↦ hx (hαV i h.1 h.2 hxi)
  have h1 := hDsub (finCongr hDlen.symm i) (subset_closure hgi)
  have h2 : (f ⟨(finCongr hDlen.symm i).val, by rw [finCongr_apply, Fin.val_cast]; exact i.isLt⟩) =
      f i := rfl
  rw [h2] at h1
  have := i.isLt
  rcases Nat.lt_or_ge i.val α with h | h
  · exact hfirst (f i) (by dsimp only [f]; omega) h1
  · exact hlast (f i) (by dsimp only [f]; omega) h1

/-! ### Piecewise linear oscillations -/

/-- Radii decreasing geometrically from one. -/
private structure Radii where
  r : ℕ → ℝ
  zero : r 0 = 1
  pos : ∀ n, 0 < r n
  half : ∀ n, r (n + 1) ≤ r n / 2

namespace Radii

variable (R : Radii)

private theorem lt_succ (n : ℕ) : R.r (n + 1) < R.r n := by
  have := R.half n
  have := R.pos n
  linarith

private theorem anti : Antitone R.r := antitone_nat_of_succ_le fun n ↦ (R.lt_succ n).le

private theorem le_one (n : ℕ) : R.r n ≤ 1 := R.zero ▸ R.anti (Nat.zero_le n)

private theorem tendsto : Tendsto R.r atTop (𝓝 0) := by
  have h : ∀ n, R.r n ≤ (1 / 2 : ℝ) ^ n := by
    intro n
    induction n with
    | zero => simp [R.zero]
    | succ n ih =>
      rw [pow_succ]
      have := R.half n
      linarith
  exact squeeze_zero (fun n ↦ (R.pos n).le) h
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num))

/-- The interpolation ramp between consecutive radii. -/
private def lam (n : ℕ) (t : ℝ) : ℝ := max 0 (min 1 ((R.r n - t) / (R.r n - R.r (n + 1))))

private theorem lam_of_ge {n : ℕ} {t : ℝ} (h : R.r n ≤ t) : R.lam n t = 0 := by
  have h1 : (R.r n - t) / (R.r n - R.r (n + 1)) ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith [R.lt_succ n])
  exact max_eq_left ((min_le_right _ _).trans h1)

private theorem lam_of_le {n : ℕ} {t : ℝ} (h : t ≤ R.r (n + 1)) : R.lam n t = 1 := by
  have h1 : 1 ≤ (R.r n - t) / (R.r n - R.r (n + 1)) := by
    rw [one_le_div (by linarith [R.lt_succ n])]
    linarith
  rw [lam, min_eq_left h1, max_eq_right zero_le_one]

private theorem lam_mem (n : ℕ) (t : ℝ) : 0 ≤ R.lam n t ∧ R.lam n t ≤ 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

/-- The piecewise linear function with value `s n` at the `n`th radius. -/
private def u (s : ℕ → ℝ) (t : ℝ) : ℝ := s 0 + ∑' n, (s (n + 1) - s n) * R.lam n t

private theorem u_eq_sum (s : ℕ → ℝ) {t : ℝ} {M : ℕ} (h : R.r M ≤ t) :
    R.u s t = s 0 + ∑ n ∈ Finset.range M, (s (n + 1) - s n) * R.lam n t := by
  rw [u, tsum_eq_sum]
  intro n hn
  rw [Finset.mem_range, not_lt] at hn
  rw [R.lam_of_ge ((R.anti hn).trans h), mul_zero]

private theorem u_band (s : ℕ → ℝ) {n : ℕ} {t : ℝ} (h1 : R.r (n + 1) ≤ t) (h2 : t ≤ R.r n) :
    R.u s t = s n + (s (n + 1) - s n) * R.lam n t := by
  rw [R.u_eq_sum s h1, Finset.sum_range_succ]
  have : ∑ k ∈ Finset.range n, (s (k + 1) - s k) * R.lam k t =
      ∑ k ∈ Finset.range n, (s (k + 1) - s k) := by
    refine Finset.sum_congr rfl fun k hk ↦ ?_
    rw [R.lam_of_le (h2.trans (R.anti (Finset.mem_range.mp hk))), mul_one]
  rw [this, Finset.sum_range_sub]
  ring

private theorem u_of_one_le (s : ℕ → ℝ) {t : ℝ} (h : 1 ≤ t) : R.u s t = s 0 := by
  rw [R.u_eq_sum s (M := 0) (R.zero ▸ h)]
  simp

private theorem u_node (s : ℕ → ℝ) (n : ℕ) : R.u s (R.r n) = s n := by
  rw [R.u_band s (R.lt_succ n).le le_rfl, R.lam_of_ge le_rfl, mul_zero, add_zero]

private theorem continuousAt_u (s : ℕ → ℝ) {t : ℝ} (ht : 0 < t) : ContinuousAt (R.u s) t := by
  obtain ⟨M, hM⟩ := (R.tendsto.eventually (gt_mem_nhds ht)).exists
  have h : (fun x ↦ s 0 + ∑ n ∈ Finset.range M, (s (n + 1) - s n) * R.lam n x) =ᶠ[𝓝 t]
      R.u s := by
    filter_upwards [lt_mem_nhds hM] with x hx
    exact (R.u_eq_sum s hx.le).symm
  refine ContinuousAt.congr (Continuous.continuousAt ?_) h
  unfold lam
  fun_prop

private theorem exists_band {t : ℝ} (ht : 0 < t) (ht1 : t ≤ 1) :
    ∃ n, R.r (n + 1) ≤ t ∧ t ≤ R.r n := by
  classical
  have h : ∃ n, R.r (n + 1) ≤ t := by
    obtain ⟨M, hM⟩ := (R.tendsto.eventually (gt_mem_nhds ht)).exists
    exact ⟨M, ((R.lt_succ M).trans hM).le⟩
  refine ⟨Nat.find h, Nat.find_spec h, ?_⟩
  rcases hn : Nat.find h with _ | m
  · rwa [R.zero]
  · have := Nat.find_min h (show m < Nat.find h by omega)
    exact (not_le.mp this).le

private theorem u_depends {s s' : ℕ → ℝ} {M : ℕ} (h : ∀ n ≤ M, s n = s' n) {t : ℝ}
    (ht : R.r M ≤ t) : R.u s t = R.u s' t := by
  rw [R.u_eq_sum s ht, R.u_eq_sum s' ht, h 0 (Nat.zero_le _)]
  congr 1
  refine Finset.sum_congr rfl fun n hn ↦ ?_
  rw [Finset.mem_range] at hn
  rw [h n hn.le, h (n + 1) hn]

private theorem u_mem {s : ℕ → ℝ} (h0 : s 0 = 0) {k : ℕ} {lo hi : ℝ}
    (hs : ∀ n ≥ k, s n ∈ Icc lo hi) {t : ℝ} (ht : 0 < t) (htk : t ≤ R.r k) :
    R.u s t ∈ Icc lo hi := by
  obtain ⟨n, h1, h2⟩ := R.exists_band ht (htk.trans (R.le_one k))
  rcases Nat.lt_or_ge n k with hn | hn
  · have h3 : R.r k ≤ R.r (n + 1) := R.anti hn
    have : t = R.r k := le_antisymm htk (h3.trans h1)
    rw [this, R.u_node]
    exact hs k le_rfl
  · rw [R.u_band s h1 h2]
    have := h0
    have hl := R.lam_mem n t
    have ha := hs n hn
    have hb := hs (n + 1) (by omega)
    have : s n + (s (n + 1) - s n) * R.lam n t =
        (1 - R.lam n t) • s n + R.lam n t • s (n + 1) := by
      simp only [smul_eq_mul]; ring
    rw [this]
    exact convex_Icc lo hi ha hb (by linarith) hl.1 (by ring)

private theorem u_bound {s : ℕ → ℝ} (h0 : s 0 = 0) {B : ℝ} (hs : ∀ n, s n ∈ Icc (-B) B)
    {t : ℝ} (ht : 0 < t) : R.u s t ∈ Icc (-B) B := by
  rcases le_total t 1 with h | h
  · exact R.u_mem h0 (k := 0) (fun n _ ↦ hs n) ht (R.zero ▸ h)
  · rw [R.u_of_one_le s h]; exact hs 0

/-- Between two visits to zero and to `h`, every intermediate value is taken. -/
private theorem exists_u_eq {s : ℕ → ℝ} {a h : ℝ} (hh : h ∈ Icc 0 a)
    (h0 : ∀ N, ∃ n ≥ N, s n = 0) (ha : ∀ N, ∃ n ≥ N, s n = a) {δ : ℝ} (hδ : 0 < δ) :
    ∃ t, 0 < t ∧ t < δ ∧ R.u s t = h := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (R.tendsto.eventually (gt_mem_nhds hδ))
  obtain ⟨n₁, hn₁, hz⟩ := h0 N
  obtain ⟨n₂, hn₂, hz'⟩ := ha n₁
  have hle : R.r n₂ ≤ R.r n₁ := R.anti hn₂
  have hc : ContinuousOn (R.u s) (Icc (R.r n₂) (R.r n₁)) := fun x hx ↦
    (R.continuousAt_u s ((R.pos n₂).trans_le hx.1)).continuousWithinAt
  have : h ∈ Icc (R.u s (R.r n₁)) (R.u s (R.r n₂)) := by
    rw [R.u_node, R.u_node, hz, hz']
    exact hh
  obtain ⟨t, ht, hth⟩ := intermediate_value_Icc' hle hc this
  exact ⟨t, (R.pos n₂).trans_le ht.1, lt_of_le_of_lt ht.2 (hN n₁ hn₁), hth⟩

end Radii

/-! ### Graphs over the pseudo-arc -/

section Graph

variable {ι : Type} (R : Radii) (c : ι → P) (s : ℕ → ι → ℝ) (a : ι → ℝ)

/-- The graph with arcs of heights `a` over the centres `c`. -/
private def graph : Set (P × (ι → ℝ)) :=
  {y | ∀ i, (y.1 ≠ c i → y.2 i = R.u (fun n ↦ s n i) (dist y.1 (c i))) ∧
    (y.1 = c i → y.2 i ∈ Icc 0 (a i))}

/-- The standing assumptions on the rows: eventually between zero and the height. -/
private structure Tame : Prop where
  zero : ∀ i, s 0 i = 0
  height : ∀ i, 0 ≤ a i
  eventually : ∀ i, ∃ k, ∀ n ≥ k, s n i ∈ Icc 0 (a i)

/-- The rows return simultaneously to zero and to the full heights infinitely often. -/
private def Recur : Prop :=
  ∀ i, (∀ N, ∃ n ≥ N, s n i = 0) ∧ (∀ N, ∃ n ≥ N, s n i = a i)

variable {R c s a}

private theorem isClosed_graph [Countable ι] (h : Tame s a) : IsClosed (graph R c s a) := by
  refine IsSeqClosed.isClosed fun y z hy hz i ↦ ?_
  have h1 : Tendsto (fun j ↦ (y j).1) atTop (𝓝 z.1) := (continuous_fst.tendsto z).comp hz
  have h2 : Tendsto (fun j ↦ (y j).2 i) atTop (𝓝 (z.2 i)) :=
    (((continuous_apply i).comp continuous_snd).tendsto z).comp hz
  have h3 : Tendsto (fun j ↦ dist (y j).1 (c i)) atTop (𝓝 (dist z.1 (c i))) :=
    h1.dist tendsto_const_nhds
  constructor
  · intro hne
    have hpos : 0 < dist z.1 (c i) := dist_pos.mpr hne
    have h4 : Tendsto (fun j ↦ R.u (fun n ↦ s n i) (dist (y j).1 (c i))) atTop
        (𝓝 (R.u (fun n ↦ s n i) (dist z.1 (c i)))) :=
      (R.continuousAt_u _ hpos).tendsto.comp h3
    refine tendsto_nhds_unique h2 (h4.congr' ?_)
    filter_upwards [h1.eventually_ne hne] with j hj
    exact ((hy j i).1 hj).symm
  · intro he
    obtain ⟨k, hk⟩ := h.eventually i
    rw [he, dist_self] at h3
    refine isClosed_Icc.mem_of_tendsto h2 ?_
    filter_upwards [h3.eventually (gt_mem_nhds (R.pos k))] with j hj
    by_cases hc : (y j).1 = c i
    · exact (hy j i).2 hc
    · rw [(hy j i).1 hc]
      exact R.u_mem (h.zero i) hk (dist_pos.mpr hc) hj.le

private theorem exists_bound (h : Tame s a) (i : ι) :
    ∃ B, 0 ≤ B ∧ a i ≤ B ∧ ∀ n, s n i ∈ Icc (-B) B := by
  obtain ⟨k, hk⟩ := h.eventually i
  refine ⟨a i + ∑ n ∈ Finset.range k, |s n i|, ?_, ?_, fun n ↦ ?_⟩
  · have := h.height i
    positivity
  · exact le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ ↦ abs_nonneg _)
  · have hs : (0 : ℝ) ≤ ∑ n ∈ Finset.range k, |s n i| :=
      Finset.sum_nonneg fun _ _ ↦ abs_nonneg _
    have := h.height i
    rw [mem_Icc, ← abs_le]
    rcases Nat.lt_or_ge n k with hn | hn
    · have := Finset.single_le_sum (f := fun n ↦ |s n i|) (fun _ _ ↦ abs_nonneg _)
        (Finset.mem_range.mpr hn)
      linarith
    · have := hk n hn
      rw [abs_of_nonneg this.1]
      linarith [this.2]

private theorem isCompact_graph [Countable ι] (h : Tame s a) : IsCompact (graph R c s a) := by
  choose B hB0 hBa hB using exists_bound h
  have hsub : graph R c s a ⊆ univ ×ˢ Set.pi univ (fun i ↦ Icc (-B i) (B i)) := by
    intro y hy
    refine ⟨mem_univ _, fun i _ ↦ ?_⟩
    by_cases hc : y.1 = c i
    · have := (hy i).2 hc
      exact ⟨by linarith [this.1, hB0 i], this.2.trans (hBa i)⟩
    · rw [(hy i).1 hc]
      exact R.u_bound (h.zero i) (hB i) (dist_pos.mpr hc)
  exact (isCompact_univ.prod (isCompact_univ_pi fun _ ↦ isCompact_Icc)).of_isClosed_subset
    (isClosed_graph h) hsub

variable (R c s) in
/-- The point over `x` whose coordinate at a centre is zero. -/
private def point [DecidableEq P] (x : P) : P × (ι → ℝ) :=
  (x, fun i ↦ if x = c i then 0 else R.u (fun n ↦ s n i) (dist x (c i)))

private theorem point_mem [DecidableEq P] (h : ∀ i, 0 ≤ a i) (x : P) :
    point R c s x ∈ graph R c s a := by
  intro i
  constructor
  · intro hx
    exact ite_eq_right (hx)
  · intro hx
    have : (point R c s x).2 i = 0 := ite_eq_left (hx)
    rw [this]
    exact ⟨le_rfl, h i⟩

private theorem eq_of_not_center {y z : P × (ι → ℝ)} (hy : y ∈ graph R c s a)
    (hz : z ∈ graph R c s a) (h : y.1 = z.1) (hc : ∀ i, y.1 ≠ c i) : y = z := by
  refine Prod.ext h (funext fun i ↦ ?_)
  rw [(hy i).1 (hc i), (hz i).1 (h ▸ hc i), h]

private theorem isPreconnected_fiber (hc : Injective c) (x : P) :
    IsPreconnected {y : P × (ι → ℝ) | y ∈ graph R c s a ∧ y.1 = x} := by
  classical
  by_cases hx : ∃ i, x = c i
  · obtain ⟨i, rfl⟩ := hx
    have : {y : P × (ι → ℝ) | y ∈ graph R c s a ∧ y.1 = c i} =
        (fun t ↦ (c i, update (point R c s (c i)).2 i t)) '' Icc 0 (a i) := by
      ext y
      constructor
      · rintro ⟨hy, hyx⟩
        refine ⟨y.2 i, (hy i).2 hyx, Prod.ext hyx.symm (funext fun j ↦ ?_)⟩
        dsimp only
        by_cases hj : j = i
        · rw [hj, update_self]
        · have hne : c i ≠ c j := fun he ↦ hj (hc he).symm
          rw [update_of_ne hj, (hy j).1 (hyx ▸ hne), hyx]
          exact ite_eq_right (hne)
      · rintro ⟨t, ht, rfl⟩
        refine ⟨fun j ↦ ⟨fun hne ↦ ?_, fun he ↦ ?_⟩, rfl⟩
        · have hj : j ≠ i := fun hj ↦ hne (congrArg c hj.symm)
          dsimp only at hne ⊢
          rw [update_of_ne hj]
          exact ite_eq_right (hne)
        · have hj : j = i := (hc he).symm
          dsimp only
          rw [hj, update_self]
          exact ht
    rw [this]
    refine isPreconnected_Icc.image _ (Continuous.continuousOn ?_)
    exact continuous_const.prodMk (continuous_const.update i continuous_id)
  · push Not at hx
    refine Set.Subsingleton.isPreconnected fun y hy z hz ↦ ?_
    exact eq_of_not_center hy.1 hz.1 (hy.2.trans hz.2.symm) (fun i ↦ hy.2 ▸ hx i)

private theorem connectedSpace_graph [Countable ι] (hc : Injective c) (h : Tame s a) :
    ConnectedSpace (graph R c s a) := by
  classical
  have : CompactSpace (graph R c s a) := isCompact_iff_compactSpace.mp (isCompact_graph h)
  have : Nonempty (graph R c s a) :=
    ⟨⟨_, point_mem h.height (Classical.arbitrary P)⟩⟩
  let π : graph R c s a → P := fun y ↦ y.val.1
  have hπ : Continuous π := continuous_fst.comp continuous_subtypeVal
  have hfib : ∀ x, IsPreconnected (π ⁻¹' {x}) := by
    intro x
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
    have : Subtype.val '' (π ⁻¹' {x}) = {y : P × (ι → ℝ) | y ∈ graph R c s a ∧ y.1 = x} := by
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩
        exact ⟨z.property, hz⟩
      · rintro ⟨hy, hyx⟩
        exact ⟨⟨y, hy⟩, hyx, rfl⟩
    rw [this]
    exact isPreconnected_fiber hc x
  refine { toPreconnectedSpace := ⟨?_⟩, toNonempty := inferInstance }
  rw [isPreconnected_closed_iff]
  intro t t' ht ht' hcov hne hne'
  have hA : IsClosed (π '' t) := (ht.isCompact.image hπ).isClosed
  have hB : IsClosed (π '' t') := (ht'.isCompact.image hπ).isClosed
  have hsur : univ ⊆ π '' t ∪ π '' t' := by
    intro x _
    have hy : π ⟨_, point_mem h.height x⟩ = x := rfl
    rcases hcov (mem_univ (⟨_, point_mem (R := R) (c := c) (s := s) h.height x⟩ :
      graph R c s a)) with h1 | h1
    · exact Or.inl ⟨_, h1, hy⟩
    · exact Or.inr ⟨_, h1, hy⟩
  have h1 : (π '' t).Nonempty := (hne.mono inter_subset_right).image π
  have h2 : (π '' t').Nonempty := (hne'.mono inter_subset_right).image π
  obtain ⟨x, -, ⟨y, hyt, hyx⟩, z, hzt, hzx⟩ :=
    isPreconnected_closed_iff.mp isPreconnected_univ _ _ hA hB hsur
      (by rwa [univ_inter]) (by rwa [univ_inter])
  obtain ⟨w, -, hw⟩ := isPreconnected_closed_iff.mp (hfib x) t t' ht ht'
    ((subset_univ _).trans hcov) ⟨y, hyx, hyt⟩ ⟨z, hzx, hzt⟩
  exact ⟨w, mem_univ _, hw⟩

/-- A subcontinuum with nondegenerate base contains every fibre over its base. -/
private theorem mem_of_fst_mem (hr : Recur s a) (hc : Injective c)
    {K : Set (P × (ι → ℝ))} (hK : IsCompact K) (hKp : IsPreconnected K)
    (hsub : K ⊆ graph R c s a) (hnd : (Prod.fst '' K).Nontrivial)
    {y : P × (ι → ℝ)} (hy : y ∈ graph R c s a) (hyK : y.1 ∈ Prod.fst '' K) : y ∈ K := by
  by_cases hx : ∃ i, y.1 = c i
  swap
  · push Not at hx
    obtain ⟨z, hz, hzy⟩ := hyK
    have : y = z := eq_of_not_center hy (hsub hz) hzy.symm hx
    exact this ▸ hz
  obtain ⟨i, hi⟩ := hx
  obtain ⟨x', hx', hne⟩ := hnd.exists_ne y.1
  have hδ : 0 < dist x' y.1 := dist_pos.mpr hne
  have hL : IsPreconnected (Prod.fst '' K) := hKp.image _ continuous_fst.continuousOn
  have hex : ∀ n : ℕ, ∃ z ∈ K, dist z.1 (c i) < 1 / (n + 1 : ℝ) ∧ z.1 ≠ c i ∧
      z.2 i = y.2 i := by
    intro n
    obtain ⟨t, ht0, htδ, htu⟩ := R.exists_u_eq (s := fun m ↦ s m i) ((hy i).2 hi)
      (hr i).1 (hr i).2 (lt_min hδ (show (0 : ℝ) < 1 / (n + 1 : ℝ) by positivity))
    have hmem : t ∈ Icc (dist y.1 y.1) (dist x' y.1) := by
      rw [dist_self]
      exact ⟨ht0.le, (htδ.trans_le (min_le_left _ _)).le⟩
    obtain ⟨x, hxL, hxt⟩ := hL.intermediate_value hyK hx'
      (continuous_id.dist continuous_const).continuousOn hmem
    obtain ⟨z, hz, hzx⟩ := hxL
    have hd : dist z.1 (c i) = t := by rw [hzx, ← hi]; exact hxt
    have hzne : z.1 ≠ c i := dist_pos.mp (hd ▸ ht0)
    refine ⟨z, hz, hd ▸ htδ.trans_le (min_le_right _ _), hzne, ?_⟩
    rw [(hsub hz i).1 hzne, hd, htu]
  choose z hzK hzd hzne hzi using hex
  have h1 : Tendsto (fun n ↦ dist (z n).1 (c i)) atTop (𝓝 0) :=
    squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ (hzd n).le)
      tendsto_one_div_add_atTop_nhds_zero_nat
  have h2 : Tendsto (fun n ↦ (z n).1) atTop (𝓝 y.1) := by
    rw [hi]
    exact tendsto_iff_dist_tendsto_zero.mpr h1
  refine hK.isClosed.mem_of_tendsto (b := atTop) (f := z) ?_ (Eventually.of_forall hzK)
  refine h2.prodMk_nhds (tendsto_pi_nhds.mpr fun j ↦ ?_)
  by_cases hj : j = i
  · subst hj
    simp only [hzi]
    exact tendsto_const_nhds
  · have hne' : y.1 ≠ c j := fun he ↦ hj (hc (he ▸ hi ▸ rfl))
    have hpos : 0 < dist y.1 (c j) := dist_pos.mpr hne'
    rw [(hy j).1 hne']
    have h3 := (R.continuousAt_u (fun n ↦ s n j) hpos).tendsto.comp
      (h2.dist (tendsto_const_nhds (x := c j)))
    refine h3.congr' ?_
    filter_upwards [h2.eventually_ne hne'] with n hn
    exact ((hsub (hzK n) j).1 hn).symm

/-- The top of an arc is a point at which subcontinua are nested. -/
private theorem nestedAt_top (hr : Recur s a)
    (hc : Injective c) (e : graph R c s a) (i : ι) (he : e.val.1 = c i) (hei : e.val.2 i = a i) :
    NestedAt e := by
  intro A B hA hAp hB hBp heA heB
  have hv : Continuous (Subtype.val : graph R c s a → P × (ι → ℝ)) := continuous_subtypeVal
  have hA' : IsCompact (Subtype.val '' A) := hA.image hv
  have hB' : IsCompact (Subtype.val '' B) := hB.image hv
  have hAp' : IsPreconnected (Subtype.val '' A) := hAp.image _ hv.continuousOn
  have hBp' : IsPreconnected (Subtype.val '' B) := hBp.image _ hv.continuousOn
  have hAs : Subtype.val '' A ⊆ graph R c s a := Subtype.coe_image_subset _ _
  have hBs : Subtype.val '' B ⊆ graph R c s a := Subtype.coe_image_subset _ _
  suffices Subtype.val '' A ⊆ Subtype.val '' B ∨ Subtype.val '' B ⊆ Subtype.val '' A by
    simpa only [image_subset_image_iff Subtype.val_injective] using this
  have heA' : e.val ∈ Subtype.val '' A := mem_image_of_mem _ heA
  have heB' : e.val ∈ Subtype.val '' B := mem_image_of_mem _ heB
  generalize Subtype.val '' A = A' at *
  generalize Subtype.val '' B = B' at *
  have hcA : c i ∈ Prod.fst '' A' := he ▸ mem_image_of_mem _ heA'
  have hcB : c i ∈ Prod.fst '' B' := he ▸ mem_image_of_mem _ heB'
  have hpa : IsPreconnected (Prod.fst '' A') := hAp'.image _ continuous_fst.continuousOn
  have hpb : IsPreconnected (Prod.fst '' B') := hBp'.image _ continuous_fst.continuousOn
  have hfib : ∀ K : Set (P × (ι → ℝ)), ¬(Prod.fst '' K).Nontrivial → c i ∈ Prod.fst '' K →
      ∀ z ∈ K, z.1 = c i := fun K hK hcK z hz ↦
    (not_nontrivial_iff.mp hK) (mem_image_of_mem _ hz) hcK
  by_cases hAn : (Prod.fst '' A').Nontrivial
  · by_cases hBn : (Prod.fst '' B').Nontrivial
    · rcases PseudoArcConstruction.hasNestedSubcontinua _ _ (hA'.image continuous_fst) hpa
          (hB'.image continuous_fst) hpb ⟨c i, hcA, hcB⟩ with h1 | h1
      · exact Or.inl fun z hz ↦ mem_of_fst_mem hr hc hB' hBp' hBs hBn (hAs hz)
          (h1 (mem_image_of_mem _ hz))
      · exact Or.inr fun z hz ↦ mem_of_fst_mem hr hc hA' hAp' hAs hAn (hBs hz)
          (h1 (mem_image_of_mem _ hz))
    · refine Or.inr fun z hz ↦ mem_of_fst_mem hr hc hA' hAp' hAs hAn (hBs hz) ?_
      rw [hfib B' hBn hcB z hz]
      exact hcA
  · by_cases hBn : (Prod.fst '' B').Nontrivial
    · refine Or.inl fun z hz ↦ mem_of_fst_mem hr hc hB' hBp' hBs hBn (hAs hz) ?_
      rw [hfib A' hAn hcA z hz]
      exact hcB
    · have hA1 := hfib A' hAn hcA
      have hB1 := hfib B' hBn hcB
      have hinj : ∀ z w : P × (ι → ℝ), z ∈ graph R c s a → w ∈ graph R c s a → z.1 = c i →
          w.1 = c i → z.2 i = w.2 i → z = w := by
        intro z w hz hw h1 h2 h3
        refine Prod.ext (h1.trans h2.symm) (funext fun j ↦ ?_)
        by_cases hj : j = i
        · rw [hj, h3]
        · have hne : c i ≠ c j := fun he ↦ hj (hc he).symm
          rw [(hz j).1 (h1 ▸ hne), (hw j).1 (h2 ▸ hne), h1, h2]
      have hev : Continuous fun z : P × (ι → ℝ) ↦ z.2 i :=
        (continuous_apply i).comp continuous_snd
      have hIA : IsPreconnected ((fun z : P × (ι → ℝ) ↦ z.2 i) '' A') :=
        hAp'.image _ hev.continuousOn
      have hIB : IsPreconnected ((fun z : P × (ι → ℝ) ↦ z.2 i) '' B') :=
        hBp'.image _ hev.continuousOn
      by_contra hcon
      rw [not_or, not_subset, not_subset] at hcon
      obtain ⟨⟨z, hzA, hzB⟩, w, hwB, hwA⟩ := hcon
      have htop : ∀ z ∈ graph R c s a, z.1 = c i → z.2 i ≤ a i := fun z hz h1 ↦
        ((hz i).2 h1).2
      have heA2 : a i ∈ (fun z : P × (ι → ℝ) ↦ z.2 i) '' A' := ⟨e.val, heA', hei⟩
      have heB2 : a i ∈ (fun z : P × (ι → ℝ) ↦ z.2 i) '' B' := ⟨e.val, heB', hei⟩
      rcases le_total (z.2 i) (w.2 i) with hle | hle
      · have : w.2 i ∈ (fun z : P × (ι → ℝ) ↦ z.2 i) '' A' :=
          hIA.ordConnected.out ⟨z, hzA, rfl⟩ heA2 ⟨hle, htop w (hBs hwB) (hB1 w hwB)⟩
        obtain ⟨v, hv, hvw⟩ := this
        exact hwA (hinj v w (hAs hv) (hBs hwB) (hA1 v hv) (hB1 w hwB) hvw ▸ hv)
      · have : z.2 i ∈ (fun z : P × (ι → ℝ) ↦ z.2 i) '' B' :=
          hIB.ordConnected.out ⟨w, hwB, rfl⟩ heB2 ⟨hle, htop z (hAs hzA) (hA1 z hzA)⟩
        obtain ⟨v, hv, hvz⟩ := this
        exact hzB (hinj v z (hBs hv) (hAs hzA) (hB1 v hv) (hA1 z hzA) hvz ▸ hv)

end Graph

/-! ### The finite extension lemma -/

section Finite

variable (R : Radii) (c : ℕ → P) (m : ℕ) (b : ℝ)

/-- The graph over the first `m` centres with heights `a i * b`. -/
private def Y (s : ℕ → ℕ → ℝ) (a : Fin m → ℕ) : Set (P × (Fin m → ℝ)) :=
  graph R (fun i : Fin m ↦ c i.val) (fun n i ↦ s n i.val) (fun i ↦ (a i : ℝ) * b)

/-- A row is bounded by the heights and has small spread. -/
private def RowOK (a : Fin m → ℕ) (v : ℕ → ℝ) : Prop :=
  ∀ i : Fin m, v i.val ∈ Icc 0 ((a i : ℝ) * b) ∧ ∀ j : Fin m, |v i.val - v j.val| ≤ b

/-- Consecutive rows are close. -/
private def StepOK (v w : ℕ → ℝ) : Prop := ∀ i < m, |w i - v i| ≤ b

/-- The conditions on an infinite completion of the rows with heights `a`. -/
private structure Good (a : Fin m → ℕ) (k : ℕ) (s : ℕ → ℕ → ℝ) : Prop where
  zero : ∀ i < m, s 0 i = 0
  start : ∀ i < m, s k i = 0
  row : ∀ n ≥ k, RowOK m b a (s n)
  step : ∀ n ≥ k, StepOK m b (s n) (s (n + 1))

/-- Simultaneous zeros and simultaneous full heights occur infinitely often. -/
private structure Rec (a : Fin m → ℕ) (s : ℕ → ℕ → ℝ) : Prop where
  zero : ∀ N, ∃ n ≥ N, ∀ i < m, s n i = 0
  top : ∀ N, ∃ n ≥ N, ∀ i : Fin m, s n i.val = (a i : ℝ) * b

variable {R c m b}

private theorem tame_of_good (hb : 0 ≤ b) {a : Fin m → ℕ} {k : ℕ} {s : ℕ → ℕ → ℝ}
    (h : Good m b a k s) : Tame (fun n (i : Fin m) ↦ s n i.val) (fun i ↦ (a i : ℝ) * b) :=
  ⟨fun i ↦ h.zero i.val i.isLt, fun _ ↦ mul_nonneg (Nat.cast_nonneg _) hb,
    fun i ↦ ⟨k, fun n hn ↦ (h.row n hn i).1⟩⟩

private theorem recur_of_rec {a : Fin m → ℕ} {s : ℕ → ℕ → ℝ} (h : Rec m b a s) :
    Recur (fun n (i : Fin m) ↦ s n i.val) (fun i ↦ (a i : ℝ) * b) := by
  intro i
  constructor
  · intro N
    obtain ⟨n, hn, h1⟩ := h.zero N
    exact ⟨n, hn, h1 i.val i.isLt⟩
  · intro N
    obtain ⟨n, hn, h1⟩ := h.top N
    exact ⟨n, hn, h1 i⟩

/-- Iterate an extension step on finite prefixes and pass to the limit. -/
private theorem exists_limit {α : Type} (Inv : (ℕ → α) → ℕ → Prop)
    (Φ : ℕ → (ℕ → α) → ℕ → (ℕ → α) → ℕ → Prop)
    (step : ∀ j s k, Inv s k → ∃ s' k', k < k' ∧ (∀ n ≤ k, s' n = s n) ∧ Inv s' k' ∧
      Φ j s k s' k') (s₀ : ℕ → α) (k₀ : ℕ) (h₀ : Inv s₀ k₀) :
    ∃ (S : ℕ → ℕ → α) (K : ℕ → ℕ) (s : ℕ → α), S 0 = s₀ ∧ K 0 = k₀ ∧ StrictMono K ∧
      (∀ j, Inv (S j) (K j)) ∧ (∀ j, Φ j (S j) (K j) (S (j + 1)) (K (j + 1))) ∧
      (∀ j n, n ≤ K j → s n = S j n) := by
  choose f g hlt hagree hinv hΦ using step
  let T : ℕ → {p : (ℕ → α) × ℕ // Inv p.1 p.2} := fun j ↦
    Nat.rec ⟨(s₀, k₀), h₀⟩ (fun j p ↦ ⟨(f j p.val.1 p.val.2 p.property,
      g j p.val.1 p.val.2 p.property),
      hinv j p.val.1 p.val.2 p.property⟩) j
  have hK : StrictMono fun j ↦ (T j).val.2 :=
    strictMono_nat_of_lt_succ fun j ↦ hlt j _ _ (T j).property
  have hmono : ∀ j j', j ≤ j' → ∀ n ≤ (T j).val.2, (T j').val.1 n = (T j).val.1 n := by
    intro j j' hjj
    induction j', hjj using Nat.le_induction with
    | base => intro n _; rfl
    | succ j' hjj ih =>
      intro n hn
      rw [← ih n hn]
      exact hagree j' _ _ (T j').property n (hn.trans (hK.monotone hjj))
  refine ⟨fun j ↦ (T j).val.1, fun j ↦ (T j).val.2, fun n ↦ (T n).val.1 n, rfl, rfl, hK,
    fun j ↦ (T j).property, fun j ↦ hΦ j _ _ (T j).property, fun j n hn ↦ ?_⟩
  have hnn : n ≤ (T n).val.2 := hK.id_le n
  rcases le_total n j with h | h
  · exact (hmono n j h n hnn).symm
  · exact hmono j n h n hn

private theorem exists_block_index {K : ℕ → ℕ} (hK : StrictMono K) {j n : ℕ} (h : K j ≤ n) :
    ∃ i ≥ j, K i ≤ n ∧ n < K (i + 1) := by
  induction n, h using Nat.le_induction with
  | base => exact ⟨j, le_rfl, le_rfl, hK (Nat.lt_succ_self _)⟩
  | succ n _ ih =>
    obtain ⟨i, hi, h1, h2⟩ := ih
    rcases Nat.lt_or_ge (n + 1) (K (i + 1)) with h3 | h3
    · exact ⟨i, hi, h1.trans (Nat.le_succ _), h3⟩
    · have : n + 1 = K (i + 1) := by omega
      exact ⟨i + 1, by omega, this ▸ le_rfl, this ▸ hK (Nat.lt_succ_self _)⟩

/-- The heights of the excursion from zero to the full heights and back. -/
private def tri (A j i : ℕ) : ℕ := min (min j (2 * A + 1 - j)) i

private theorem abs_natCast_sub_le {x y : ℕ} (h1 : x ≤ y + 1) (h2 : y ≤ x + 1) (hb : 0 ≤ b) :
    |(x : ℝ) * b - (y : ℝ) * b| ≤ b := by
  have h3 : (x : ℝ) ≤ y + 1 := by exact_mod_cast h1
  have h4 : (y : ℝ) ≤ x + 1 := by exact_mod_cast h2
  have h5 := mul_le_mul_of_nonneg_right h3 hb
  have h6 := mul_le_mul_of_nonneg_right h4 hb
  rw [abs_le]
  constructor <;> linarith

/-- The statement that every prefix can be completed to a chainable graph. -/
private def Ext (R : Radii) (c : ℕ → P) (m : ℕ) (b : ℝ) (a : Fin m → ℕ) : Prop :=
  ∀ (s₀ : ℕ → ℕ → ℝ) (k : ℕ), (∀ i < m, s₀ 0 i = 0) → (∀ i < m, s₀ k i = 0) →
    ∃ s : ℕ → ℕ → ℝ, (∀ n ≤ k, s n = s₀ n) ∧ Good m b a k s ∧ Rec m b a s ∧
      Snake (Y R c m b s a)

/-- A finite block which forces a small-fibre function on every completion. -/
private def Block (R : Radii) (c : ℕ → P) (m : ℕ) (b : ℝ) (a : Fin m → ℕ) : Prop :=
  ∀ (s₀ : ℕ → ℕ → ℝ) (k : ℕ), (∀ i < m, s₀ 0 i = 0) → (∀ i < m, s₀ k i = 0) → ∀ ε > (0 : ℝ),
    ∃ (s₁ : ℕ → ℕ → ℝ) (l : ℕ), k < l ∧ (∀ n ≤ k, s₁ n = s₀ n) ∧ (∀ i < m, s₁ l i = 0) ∧
      (∀ n, k ≤ n → n ≤ l → RowOK m b a (s₁ n)) ∧
      (∀ n, k ≤ n → n < l → StepOK m b (s₁ n) (s₁ (n + 1))) ∧
      ∀ s : ℕ → ℕ → ℝ, (∀ n ≤ l, ∀ i < m, s n i = s₁ n i) → Good m b a k s → Rec m b a s →
        ∃ T : Y R c m b s a → ℝ, Continuous T ∧ ∀ x y, T x = T y → dist x y < ε

/-- Lower the `p`th coordinate to at most `h` within distance `K` of `x₀`. -/
private def clipAt (p : Fin m) (K h : ℝ) (x₀ : P) (z : P × (Fin m → ℝ)) : P × (Fin m → ℝ) :=
  (z.1, update z.2 p (if dist z.1 x₀ ≤ K then min (z.2 p) h else z.2 p))

private theorem clipAt_same (p : Fin m) (K h : ℝ) (x₀ : P) (z : P × (Fin m → ℝ)) :
    (clipAt p K h x₀ z).2 p = if dist z.1 x₀ ≤ K then min (z.2 p) h else z.2 p :=
  update_self (β := fun _ : Fin m ↦ ℝ) p _ z.2

private theorem clipAt_of_ne (p : Fin m) (K h : ℝ) (x₀ : P) (z : P × (Fin m → ℝ)) {i : Fin m}
    (hi : i ≠ p) : (clipAt p K h x₀ z).2 i = z.2 i :=
  update_of_ne (β := fun _ : Fin m ↦ ℝ) hi _ z.2

private theorem sub_clipAt_nonneg (p : Fin m) (K h : ℝ) (x₀ : P) (z : P × (Fin m → ℝ)) :
    0 ≤ z.2 p - (clipAt p K h x₀ z).2 p := by
  rw [clipAt_same]
  split_ifs
  · exact sub_nonneg.mpr (min_le_left _ _)
  · rw [sub_self]

/-- A compact box containing all completions of a prefix, before and after clipping. -/
private theorem exists_box (hb : 0 ≤ b) (a : Fin m → ℕ) (p : Fin m) {h : ℝ} (h0 : 0 ≤ h)
    (hpa : h ≤ (a p : ℝ) * b) (s₀ : ℕ → ℕ → ℝ) (k : ℕ) :
    ∃ Box : Set (P × (Fin m → ℝ)), IsCompact Box ∧ ∀ s : ℕ → ℕ → ℝ,
      (∀ n < k, ∀ i < m, s n i = s₀ n i) → Good m b a k s →
        ∀ w ∈ Y R c m b s a, ∀ (K : ℝ) (x₀ : P), w ∈ Box ∧ clipAt p K h x₀ w ∈ Box := by
  set B : ℝ := (∑ i : Fin m, ∑ n ∈ Finset.range (k + 1), |s₀ n i.val|) +
    ∑ i : Fin m, (a i : ℝ) * b with hB
  have hsum1 : (0 : ℝ) ≤ ∑ i : Fin m, ∑ n ∈ Finset.range (k + 1), |s₀ n i.val| :=
    Finset.sum_nonneg fun _ _ ↦ Finset.sum_nonneg fun _ _ ↦ abs_nonneg _
  have hsum2 : (0 : ℝ) ≤ ∑ i : Fin m, (a i : ℝ) * b :=
    Finset.sum_nonneg fun _ _ ↦ mul_nonneg (Nat.cast_nonneg _) hb
  have haB : ∀ i : Fin m, (a i : ℝ) * b ≤ B := by
    intro i
    have := Finset.single_le_sum (f := fun i : Fin m ↦ (a i : ℝ) * b)
      (fun _ _ ↦ mul_nonneg (Nat.cast_nonneg _) hb) (Finset.mem_univ i)
    linarith
  refine ⟨univ ×ˢ Set.pi univ (fun _ ↦ Icc (-B) B),
    isCompact_univ.prod (isCompact_univ_pi fun _ ↦ isCompact_Icc),
    fun s hs hg w hw K x₀ ↦ ?_⟩
  have hrowB : ∀ n, ∀ i : Fin m, s n i.val ∈ Icc (-B) B := by
    intro n i
    rcases Nat.lt_or_ge n k with hn | hn
    · rw [hs n hn i.val i.isLt, mem_Icc, ← abs_le]
      have h1 := Finset.single_le_sum (f := fun n ↦ |s₀ n i.val|) (fun _ _ ↦ abs_nonneg _)
        (Finset.mem_range.mpr (show n < k + 1 by omega))
      have h2 := Finset.single_le_sum
        (f := fun i : Fin m ↦ ∑ n ∈ Finset.range (k + 1), |s₀ n i.val|)
        (fun _ _ ↦ Finset.sum_nonneg fun _ _ ↦ abs_nonneg _) (Finset.mem_univ i)
      linarith
    · have := (hg.row n hn i).1
      exact ⟨by linarith [this.1], this.2.trans (haB i)⟩
  have h1 : ∀ i : Fin m, w.2 i ∈ Icc (-B) B := by
    intro i
    by_cases hwc : w.1 = c i.val
    · have := (hw i).2 hwc
      exact ⟨by linarith [this.1], this.2.trans (haB i)⟩
    · rw [(hw i).1 hwc]
      exact R.u_bound (s := fun n ↦ s n i.val) (hg.zero i.val i.isLt) (fun n ↦ hrowB n i)
        (dist_pos.mpr hwc)
  refine ⟨⟨mem_univ _, fun i _ ↦ h1 i⟩, mem_univ _, fun i _ ↦ ?_⟩
  by_cases hi : i = p
  · rw [hi, clipAt_same]
    split_ifs
    · exact ⟨le_min (h1 p).1 (by linarith [haB p]), (min_le_right _ _).trans (hpa.trans (haB p))⟩
    · exact h1 p
  · rw [clipAt_of_ne p K h x₀ w hi]
    exact h1 i

/-- The coordinatewise description of a limit of clipped points. -/
private theorem clip_limit (hb : 0 ≤ b) (hc : Injective c) {a a' : Fin m → ℕ} {p : Fin m}
    (ha'ne : ∀ i ≠ p, a' i = a i) {k : ℕ} {s' : ℕ → ℕ → ℝ} (hgood : Good m b a' k s')
    {s : ℕ → ℕ → ℕ → ℝ} {l : ℕ → ℕ} (hg : ∀ j, Good m b a k (s j))
    (hagree : ∀ j, ∀ n ≤ l j, ∀ i < m, s j n i = s' n i)
    (hl : Tendsto (fun j ↦ R.r (l j)) atTop (𝓝 0))
    {e' : P × (Fin m → ℝ)} (he'1 : e'.1 = c p.val) (he'p : e'.2 p = (a' p : ℝ) * b)
    (he'mem : e' ∈ Y R c m b s' a')
    (x : ℕ → P × (Fin m → ℝ)) (x₀ w : P × (Fin m → ℝ)) (hx : ∀ j, x j ∈ Y R c m b (s j) a)
    (hxlim : Tendsto x atTop (𝓝 x₀))
    (hclim : Tendsto (fun j ↦ clipAt p (R.r k) ((a' p : ℝ) * b) (c p.val) (x j)) atTop (𝓝 w)) :
    w ∈ Y R c m b s' a' ∧ w.1 = x₀.1 ∧ (∀ i ≠ p, w.2 i = x₀.2 i) ∧ 0 ≤ x₀.2 p - w.2 p ∧
      (0 < x₀.2 p - w.2 p → w = e') := by
  set h' : ℝ := (a' p : ℝ) * b with hh'
  have h'0 : 0 ≤ h' := mul_nonneg (Nat.cast_nonneg _) hb
  set cf : Fin m → P := fun i ↦ c i.val with hcf
  have hcfi : Injective cf := fun i j h ↦ Fin.ext (hc h)
  set U : (ℕ → ℕ → ℝ) → Fin m → ℝ → ℝ := fun s i t ↦ R.u (fun n ↦ s n i.val) t with hU
  set clip : P × (Fin m → ℝ) → P × (Fin m → ℝ) := clipAt p (R.r k) h' (cf p) with hclip
  have hclipp : ∀ z, (clip z).2 p =
      if dist z.1 (cf p) ≤ R.r k then min (z.2 p) h' else z.2 p :=
    fun z ↦ clipAt_same p (R.r k) h' (cf p) z
  have hclipne : ∀ z, ∀ i ≠ p, (clip z).2 i = z.2 i :=
    fun z i hi ↦ clipAt_of_ne p (R.r k) h' (cf p) z hi
  have hexc : ∀ z, 0 ≤ z.2 p - (clip z).2 p :=
    fun z ↦ sub_clipAt_nonneg p (R.r k) h' (cf p) z
  change Tendsto (fun j ↦ clip (x j)) atTop (𝓝 w) at hclim
  have hx1 : Tendsto (fun j ↦ (x j).1) atTop (𝓝 x₀.1) := (continuous_fst.tendsto _).comp hxlim
  have hx2 : ∀ i, Tendsto (fun j ↦ (x j).2 i) atTop (𝓝 (x₀.2 i)) := fun i ↦
    (((continuous_apply i).comp continuous_snd).tendsto _).comp hxlim
  have hc2 : ∀ i, Tendsto (fun j ↦ (clip (x j)).2 i) atTop (𝓝 (w.2 i)) := fun i ↦
    (((continuous_apply i).comp continuous_snd).tendsto _).comp hclim
  have hw1 : w.1 = x₀.1 :=
    tendsto_nhds_unique ((continuous_fst.tendsto _).comp hclim :) hx1
  have hwne : ∀ i ≠ p, w.2 i = x₀.2 i := fun i hi ↦
    tendsto_nhds_unique (hc2 i) ((hx2 i).congr fun j ↦ (hclipne _ i hi).symm)
  have hex0 : 0 ≤ x₀.2 p - w.2 p :=
    ge_of_tendsto' ((hx2 p).sub (hc2 p)) fun j ↦ hexc _
  have hfar : ∀ i : Fin m, x₀.1 ≠ cf i → w.2 i = U s' i (dist x₀.1 (cf i)) := by
    intro i hne
    have hpos : 0 < dist x₀.1 (cf i) := dist_pos.mpr hne
    have hd : Tendsto (fun j ↦ dist (x j).1 (cf i)) atTop (𝓝 (dist x₀.1 (cf i))) :=
      hx1.dist tendsto_const_nhds
    have hu : Tendsto (fun j ↦ U s' i (dist (x j).1 (cf i))) atTop
        (𝓝 (U s' i (dist x₀.1 (cf i)))) := (R.continuousAt_u _ hpos).tendsto.comp hd
    refine tendsto_nhds_unique (hc2 i) (hu.congr' ?_)
    filter_upwards [hd.eventually (lt_mem_nhds (half_lt_self hpos)),
      hl.eventually (gt_mem_nhds (half_pos hpos))] with j h1 h2
    have hrl : R.r (l j) ≤ dist (x j).1 (cf i) := (h2.trans h1).le
    have hne' : (x j).1 ≠ cf i := dist_pos.mp ((half_pos hpos).trans h1)
    have hval : (x j).2 i = U s' i (dist (x j).1 (cf i)) := by
      rw [(hx j i).1 hne']
      exact R.u_depends (fun n hn ↦ hagree j n hn i.val i.isLt) hrl
    by_cases hi : i = p
    · subst hi
      rw [hclipp]
      split_ifs with hk
      · have := R.u_mem (s := fun n ↦ s' n i.val) (hgood.zero _ i.isLt)
          (fun n hn ↦ (hgood.row n hn i).1) (dist_pos.mpr hne') hk
        rw [hval, min_eq_left this.2]
      · exact hval.symm
    · rw [hclipne _ i hi, hval]
  have hnear : ∀ i : Fin m, x₀.1 = cf i → w.2 i ∈ Icc 0 ((a' i : ℝ) * b) := by
    intro i he
    have hd : Tendsto (fun j ↦ dist (x j).1 (cf i)) atTop (𝓝 0) := by
      rw [← he]; exact tendsto_iff_dist_tendsto_zero.mp hx1
    refine isClosed_Icc.mem_of_tendsto (hc2 i) ?_
    filter_upwards [hd.eventually (gt_mem_nhds (R.pos k))] with j hj
    have hval : (x j).2 i ∈ Icc 0 ((a i : ℝ) * b) := by
      by_cases hxc : (x j).1 = cf i
      · exact (hx j i).2 hxc
      · rw [(hx j i).1 hxc]
        exact R.u_mem (s := fun n ↦ s j n i.val) ((hg j).zero _ i.isLt)
          (fun n hn ↦ ((hg j).row n hn i).1)
          (dist_pos.mpr hxc) hj.le
    by_cases hi : i = p
    · subst hi
      rw [hclipp, ite_eq_left (hj.le)]
      exact ⟨le_min hval.1 h'0, min_le_right _ _⟩
    · rw [hclipne _ i hi, ha'ne i hi]
      exact hval
  have hwmem : w ∈ Y R c m b s' a' := by
    intro i
    rw [hw1]
    exact ⟨hfar i, hnear i⟩
  refine ⟨hwmem, hw1, hwne, hex0, fun hpos ↦ ?_⟩
  have hev : ∀ᶠ j in atTop, (clip (x j)).2 p = h' ∧ dist (x j).1 (cf p) ≤ R.r (l j) := by
    filter_upwards [((hx2 p).sub (hc2 p)).eventually (lt_mem_nhds hpos)] with j hj
    rw [hclipp] at hj
    split_ifs at hj with hk
    swap
    · rw [sub_self] at hj; exact absurd hj (lt_irrefl _)
    have hgt : h' < (x j).2 p := by
      by_contra h
      rw [min_eq_left (not_lt.mp h), sub_self] at hj
      exact lt_irrefl _ hj
    refine ⟨by rw [hclipp, ite_eq_left (hk), min_eq_right hgt.le], ?_⟩
    by_contra hfar'
    have hrl := (not_le.mp hfar').le
    have hne' : (x j).1 ≠ cf p := dist_pos.mp ((R.pos _).trans_le hrl)
    have hval : (x j).2 p = U s' p (dist (x j).1 (cf p)) := by
      rw [(hx j p).1 hne']
      exact R.u_depends (fun n hn ↦ hagree j n hn p.val p.isLt) hrl
    have := R.u_mem (s := fun n ↦ s' n p.val) (hgood.zero _ p.isLt)
      (fun n hn ↦ (hgood.row n hn p).1) (dist_pos.mpr hne') hk
    exact absurd (hval ▸ this.2) (not_le.mpr hgt)
  have hxc : x₀.1 = cf p := by
    have hd : Tendsto (fun j ↦ dist (x j).1 (cf p)) atTop (𝓝 (dist x₀.1 (cf p))) :=
      hx1.dist tendsto_const_nhds
    have : dist x₀.1 (cf p) ≤ 0 :=
      le_of_tendsto_of_tendsto hd hl (hev.mono fun j h ↦ h.2)
    exact dist_le_zero.mp this
  have hwp : w.2 p = h' :=
    tendsto_nhds_unique (hc2 p) (tendsto_const_nhds.congr' (hev.mono fun j h ↦ h.1.symm))
  refine Prod.ext ((hw1.trans hxc).trans he'1.symm) (funext fun i ↦ ?_)
  by_cases hi : i = p
  · rw [hi, hwp, he'p]
  · have hne : e'.1 ≠ cf i := fun h ↦ hi (hcfi (he'1.symm.trans h)).symm
    have hcp : e'.1 = cf p := he'1
    rw [(he'mem i).1 hne, (hwmem i).1 (by rw [hw1, hxc, ← hcp]; exact hne), hw1, hxc, hcp]

private theorem exists_block (hb : 0 ≤ b) (hc : Injective c) (a : Fin m → ℕ) (p : Fin m)
    (hp : 0 < a p) (hmax : ∀ i, a i ≤ a p)
    (ih : Ext R c m b (update a p (a p - 1))) : Block R c m b a := by
  intro s₀ k h00 h0k ε hε
  classical
  set a' := update a p (a p - 1) with ha'
  have ha'p : a' p = a p - 1 := update_self ..
  have ha'ne : ∀ i ≠ p, a' i = a i := fun i hi ↦ update_of_ne hi ..
  have ha'le : ∀ i, a' i ≤ a i := by
    intro i
    by_cases hi : i = p
    · rw [hi, ha'p]; omega
    · rw [ha'ne i hi]
  set h' : ℝ := (a' p : ℝ) * b with hh'
  have h'0 : 0 ≤ h' := mul_nonneg (Nat.cast_nonneg _) hb
  have haph : (a p : ℝ) * b = h' + b := by
    have : (a p : ℝ) = a' p + 1 := by exact_mod_cast (show a p = a' p + 1 by rw [ha'p]; omega)
    rw [this, hh']; ring
  obtain ⟨s', hs'0, hgood, hrec, hsnake⟩ := ih s₀ k h00 h0k
  set cf : Fin m → P := fun i ↦ c i.val with hcf
  have hcfi : Injective cf := fun i j h ↦ Fin.ext (hc h)
  have htame := tame_of_good hb hgood
  have hrecur := recur_of_rec hrec
  have hYc : CompactSpace (Y R c m b s' a') :=
    isCompact_iff_compactSpace.mp (isCompact_graph htame)
  have : ConnectedSpace (Y R c m b s' a') := connectedSpace_graph hcfi htame
  -- the top of the shortened arc
  set U : (ℕ → ℕ → ℝ) → Fin m → ℝ → ℝ := fun s i t ↦ R.u (fun n ↦ s n i.val) t with hU
  set e' : P × (Fin m → ℝ) := (cf p, update (point R cf (fun n i ↦ s' n i.val) (cf p)).2 p h')
    with he'
  have he'mem : e' ∈ Y R c m b s' a' := by
    intro i
    constructor
    · intro hne
      have hi : i ≠ p := fun hi ↦ hne (by rw [hi])
      change update (_ : Fin m → ℝ) p h' i = _
      rw [update_of_ne hi]
      exact ite_eq_right (hne)
    · intro he
      have hi : i = p := (hcfi he).symm
      change update (_ : Fin m → ℝ) p h' i ∈ _
      rw [hi, update_self]
      exact ⟨h'0, le_rfl⟩
  have he'p : e'.2 p = h' := update_self ..
  have : Nontrivial (Y R c m b s' a') := by
    obtain ⟨x, hx⟩ := exists_ne (cf p)
    refine ⟨⟨e', he'mem⟩, ⟨_, point_mem htame.height x⟩, fun h ↦ hx ?_⟩
    exact (congrArg (fun y : Y R c m b s' a' ↦ y.val.1) h).symm
  have hnest : NestedAt (⟨e', he'mem⟩ : Y R c m b s' a') :=
    nestedAt_top hrecur hcfi _ p rfl he'p
  have hε3 : 0 < ε / 3 := by positivity
  obtain ⟨q, hqc, hqe, hq0, hqfib⟩ := exists_endpoint_map hsnake hnest hε3
  have hYcl : IsClosed (Y R c m b s' a') := isClosed_graph htame
  obtain ⟨Q, hQ⟩ := ContinuousMap.exists_restrict_eq hYcl ⟨q, hqc⟩
  have hQq : ∀ y : Y R c m b s' a', Q y.val = q y := fun y ↦ DFunLike.congr_fun hQ y
  set clip : P × (Fin m → ℝ) → P × (Fin m → ℝ) := clipAt p (R.r k) h' (cf p) with hclip
  set T : P × (Fin m → ℝ) → ℝ := fun z ↦ Q (clip z) - (z.2 p - (clip z).2 p) with hT
  -- some zero row works for every completion
  have hmain : ∃ l > k, (∀ i < m, s' l i = 0) ∧
      ∀ s : ℕ → ℕ → ℝ, (∀ n ≤ l, ∀ i < m, s n i = s' n i) → Good m b a k s →
        ∀ y ∈ Y R c m b s a, ∀ z ∈ Y R c m b s a, T y = T z → dist y z < ε := by
    by_contra hcon
    have hbad : ∀ j : ℕ, ∃ (l : ℕ) (s : ℕ → ℕ → ℝ) (y z : P × (Fin m → ℝ)), j ≤ l ∧ k < l ∧
        (∀ n ≤ l, ∀ i < m, s n i = s' n i) ∧ Good m b a k s ∧ y ∈ Y R c m b s a ∧
        z ∈ Y R c m b s a ∧ T y = T z ∧ ε ≤ dist y z := by
      intro j
      obtain ⟨l, hl, hl0⟩ := hrec.zero (max (k + 1) j)
      by_contra hno
      refine hcon ⟨l, by omega, hl0, fun s h1 h2 y hy z hz hTyz ↦ ?_⟩
      by_contra hd
      exact hno ⟨l, s, y, z, by omega, by omega, h1, h2, hy, hz, hTyz, not_lt.mp hd⟩
    choose l s y z hjl hkl hagree hg hy hz hTyz hdist using hbad
    obtain ⟨Box, hBoxc, hbox⟩ := exists_box (R := R) (c := c) hb a p h'0
      (show h' ≤ (a p : ℝ) * b by rw [haph]; linarith) s₀ k
    have hmemB : ∀ j, ∀ w ∈ Y R c m b (s j) a, w ∈ Box ∧ clip w ∈ Box := fun j w hw ↦
      hbox (s j) (fun n hn i hi ↦ by
        rw [hagree j n (by have := hkl j; omega) i hi, hs'0 n hn.le]) (hg j) w hw _ _
    obtain ⟨⟨⟨y₀, z₀⟩, ⟨w₀, v₀⟩⟩, -, φ, hφ, hlim⟩ :=
      ((hBoxc.prod hBoxc).prod (hBoxc.prod hBoxc)).tendsto_subseq
        (x := fun j ↦ ((y j, z j), (clip (y j), clip (z j))))
        (fun j ↦ ⟨⟨(hmemB j _ (hy j)).1, (hmemB j _ (hz j)).1⟩,
          (hmemB j _ (hy j)).2, (hmemB j _ (hz j)).2⟩)
    have hylim : Tendsto (fun j ↦ y (φ j)) atTop (𝓝 y₀) :=
      (((continuous_fst.comp continuous_fst).tendsto _).comp hlim :)
    have hzlim : Tendsto (fun j ↦ z (φ j)) atTop (𝓝 z₀) :=
      (((continuous_snd.comp continuous_fst).tendsto _).comp hlim :)
    have hwlim : Tendsto (fun j ↦ clip (y (φ j))) atTop (𝓝 w₀) :=
      (((continuous_fst.comp continuous_snd).tendsto _).comp hlim :)
    have hvlim : Tendsto (fun j ↦ clip (z (φ j))) atTop (𝓝 v₀) :=
      (((continuous_snd.comp continuous_snd).tendsto _).comp hlim :)
    have hlφ : Tendsto (fun j ↦ R.r (l (φ j))) atTop (𝓝 0) :=
      R.tendsto.comp (tendsto_atTop_mono (fun j ↦ (hφ.id_le j).trans (hjl (φ j))) tendsto_id)
    have hcheck := fun x x₀ w hx h1 h2 ↦ clip_limit (R := R) (c := c) hb hc ha'ne hgood
      (s := fun j ↦ s (φ j)) (l := fun j ↦ l (φ j)) (fun j ↦ hg (φ j)) (fun j ↦ hagree (φ j))
      hlφ rfl he'p he'mem x x₀ w hx h1 h2
    obtain ⟨hwm, hw1, hwne, hw0, hwe⟩ := hcheck _ _ _ (fun j ↦ hy (φ j)) hylim hwlim
    obtain ⟨hvm, hv1, hvne, hv0, hve⟩ := hcheck _ _ _ (fun j ↦ hz (φ j)) hzlim hvlim
    have hev : Continuous fun z : P × (Fin m → ℝ) ↦ z.2 p :=
      (continuous_apply p).comp continuous_snd
    have hTlim : ∀ (x : ℕ → P × (Fin m → ℝ)) (x₀ w : P × (Fin m → ℝ)),
        Tendsto x atTop (𝓝 x₀) → Tendsto (fun j ↦ clip (x j)) atTop (𝓝 w) →
        Tendsto (fun j ↦ T (x j)) atTop (𝓝 (Q w - (x₀.2 p - w.2 p))) := by
      intro x x₀ w h1 h2
      exact ((Q.continuous.tendsto _).comp h2).sub
        (((hev.tendsto _).comp h1).sub ((hev.tendsto _).comp h2))
    have hTeq : Q w₀ - (y₀.2 p - w₀.2 p) = Q v₀ - (z₀.2 p - v₀.2 p) :=
      tendsto_nhds_unique ((hTlim _ _ _ hylim hwlim).congr fun j ↦ hTyz (φ j))
        (hTlim _ _ _ hzlim hvlim)
    have hdlim : ε ≤ dist y₀ z₀ :=
      ge_of_tendsto' (hylim.dist hzlim) fun j ↦ hdist (φ j)
    have hQw : Q w₀ = q ⟨w₀, hwm⟩ := hQq ⟨w₀, hwm⟩
    have hQv : Q v₀ = q ⟨v₀, hvm⟩ := hQq ⟨v₀, hvm⟩
    have hQe : Q e' = 0 := (hQq ⟨e', he'mem⟩).trans hqe
    have hback : ∀ x₀ w : P × (Fin m → ℝ), w.1 = x₀.1 → (∀ i ≠ p, w.2 i = x₀.2 i) →
        x₀ = (w.1, update w.2 p (w.2 p + (x₀.2 p - w.2 p))) := by
      intro x₀ w h1 h2
      refine Prod.ext h1.symm (funext fun i ↦ ?_)
      by_cases hi : i = p
      · subst hi
        dsimp only
        rw [update_self]; ring
      · dsimp only
        rw [update_of_ne hi, h2 i hi]
    have hpos : ∀ (x₀ z₀ w v : P × (Fin m → ℝ)), w.1 = x₀.1 → (∀ i ≠ p, w.2 i = x₀.2 i) →
        v.1 = z₀.1 → (∀ i ≠ p, v.2 i = z₀.2 i) → 0 < x₀.2 p - w.2 p → w = e' →
        (0 < z₀.2 p - v.2 p → v = e') → 0 ≤ z₀.2 p - v.2 p → 0 ≤ Q v →
        Q w - (x₀.2 p - w.2 p) = Q v - (z₀.2 p - v.2 p) → x₀ = z₀ := by
      intro x₀ z₀ w v h1 h2 h3 h4 h5 h6 h7 h8 h9 h10
      rw [h6, hQe] at h10
      rw [← h6] at h10
      have hE' : 0 < z₀.2 p - v.2 p := by linarith
      have hve' := h7 hE'
      rw [hve', hQe, ← h6] at h10
      have hE : x₀.2 p - w.2 p = z₀.2 p - e'.2 p := by
        have : w.2 p = e'.2 p := by rw [h6]
        linarith
      rw [hback x₀ w h1 h2, hback z₀ v h3 h4, hE, h6, hve']
    have hy0z0 : y₀ ≠ z₀ := fun h ↦ by
      rw [h, dist_self] at hdlim
      exact hε.not_ge hdlim
    have hqw0 : 0 ≤ Q w₀ := hQw ▸ hq0 _
    have hqv0 : 0 ≤ Q v₀ := hQv ▸ hq0 _
    have hE1 : y₀.2 p - w₀.2 p = 0 := by
      rcases hw0.lt_or_eq with h | h
      · exact absurd (hpos y₀ z₀ w₀ v₀ hw1 hwne hv1 hvne h (hwe h) hve hv0 hqv0 hTeq) hy0z0
      · exact h.symm
    have hE2 : z₀.2 p - v₀.2 p = 0 := by
      rcases hv0.lt_or_eq with h | h
      · exact absurd
          (hpos z₀ y₀ v₀ w₀ hv1 hvne hw1 hwne h (hve h) hwe hw0 hqw0 hTeq.symm).symm hy0z0
      · exact h.symm
    have hqq : q ⟨w₀, hwm⟩ = q ⟨v₀, hvm⟩ := by
      rw [← hQw, ← hQv]
      linarith
    have hd := hqfib _ _ hqq
    have h1 : y₀ = w₀ := by
      rw [hback y₀ w₀ hw1 hwne, hE1, add_zero, update_eq_self]
    have h2 : z₀ = v₀ := by
      rw [hback z₀ v₀ hv1 hvne, hE2, add_zero, update_eq_self]
    rw [h1, h2] at hdlim
    change dist w₀ v₀ < ε / 3 at hd
    linarith
  obtain ⟨l, hkl, hl0, hsmall⟩ := hmain
  have hrow' : ∀ n ≥ k, RowOK m b a (s' n) := by
    intro n hn i
    refine ⟨⟨(hgood.row n hn i).1.1, (hgood.row n hn i).1.2.trans ?_⟩, (hgood.row n hn i).2⟩
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast ha'le i) hb
  refine ⟨s', l, hkl, hs'0, hl0, fun n hn _ ↦ hrow' n hn, fun n hn _ ↦ hgood.step n hn,
    fun s hs hg _ ↦ ?_⟩
  have htg := tame_of_good hb hg
  refine ⟨fun y ↦ T y.val, ?_, fun x y hxy ↦ ?_⟩
  swap
  · exact hsmall s hs hg x.val x.property y.val y.property hxy
  have hev : Continuous fun y : Y R c m b s a ↦ y.val.2 p :=
    (continuous_apply p).comp (continuous_snd.comp continuous_subtypeVal)
  have hfst : Continuous fun y : Y R c m b s a ↦ y.val.1 :=
    continuous_fst.comp continuous_subtypeVal
  have hcl : Continuous fun y : Y R c m b s a ↦ clip y.val := by
    refine hfst.prodMk ((continuous_snd.comp continuous_subtypeVal).update p ?_)
    refine Continuous.if_le (hev.min continuous_const) hev (hfst.dist continuous_const)
      continuous_const fun y hy ↦ min_eq_left ?_
    have hne : y.val.1 ≠ cf p := dist_pos.mp (hy ▸ R.pos k)
    rw [(y.property p).1 hne]
    change R.u (fun n ↦ s n p.val) (dist y.val.1 (cf p)) ≤ h'
    rw [hy, R.u_node, hg.start _ p.isLt]
    exact h'0
  exact (Q.continuous.comp hcl).sub
    (hev.sub ((continuous_apply p).comp (continuous_snd.comp hcl)))

end Finite

/-- The sum of the heights drops at each shortening, so every prefix can be completed. -/
private theorem ext_all {R : Radii} {c : ℕ → P} {m : ℕ} {b : ℝ} (hb : 0 ≤ b) (hc : Injective c) :
    ∀ (d : ℕ) (a : Fin m → ℕ), ∑ i, a i = d → (∀ i j, a i ≤ a j + 1) → Ext R c m b a := by
  intro d
  induction d using Nat.strong_induction_on with
  | ind d ih =>
    intro a had hspread
    by_cases hzero : ∀ i, a i = 0
    · intro s₀ k h00 h0k
      set s : ℕ → ℕ → ℝ := fun n ↦ if n ≤ k then s₀ n else 0 with hs
      have hsle : ∀ n ≤ k, s n = s₀ n := fun n hn ↦ ite_eq_left hn
      have hlater : ∀ n ≥ k, ∀ i < m, s n i = 0 := by
        intro n hn i hi
        rcases hn.lt_or_eq with h | h
        · simp [hs, not_le.mpr h]
        · rw [hsle n h.ge, ← h]; exact h0k i hi
      have ha0 : ∀ i : Fin m, (a i : ℝ) * b = 0 := fun i ↦ by rw [hzero i]; simp
      have hgood : Good m b a k s := by
        refine ⟨fun i hi ↦ ?_, fun i hi ↦ hlater k le_rfl i hi, fun n hn i ↦ ?_,
          fun n hn i hi ↦ ?_⟩
        · rw [hsle 0 (Nat.zero_le _)]; exact h00 i hi
        · rw [hlater n hn i.val i.isLt, ha0]
          refine ⟨⟨le_rfl, le_rfl⟩, fun j ↦ ?_⟩
          rw [hlater n hn j.val j.isLt]
          simpa using hb
        · rw [hlater n hn i hi, hlater (n + 1) (by omega) i hi]
          simpa using hb
      refine ⟨s, hsle, hgood, ⟨fun N ↦ ?_, fun N ↦ ?_⟩, ?_⟩
      · exact ⟨max N k, le_max_left _ _, hlater _ (le_max_right _ _)⟩
      · refine ⟨max N k, le_max_left _ _, fun i ↦ ?_⟩
        rw [hlater _ (le_max_right _ _) i.val i.isLt, ha0]
      · have htame := tame_of_good hb hgood
        have hcf : Injective fun i : Fin m ↦ c i.val := fun i j h ↦ Fin.ext (hc h)
        have : CompactSpace (Y R c m b s a) :=
          isCompact_iff_compactSpace.mp (isCompact_graph htame)
        let π : Y R c m b s a → P := fun y ↦ y.val.1
        have hπ : Continuous π := continuous_fst.comp continuous_subtypeVal
        have hinj : Injective π := by
          intro x y hxy
          refine Subtype.ext (Prod.ext hxy (funext fun i ↦ ?_))
          have key : ∀ z w : Y R c m b s a, z.val.1 = w.val.1 → z.val.1 = c i.val →
              z.val.2 i = w.val.2 i := by
            intro z w hzw hzc
            have h1 : z.val.2 i ∈ Icc 0 ((a i : ℝ) * b) := (z.property i).2 hzc
            have h2 : w.val.2 i ∈ Icc 0 ((a i : ℝ) * b) := (w.property i).2 (hzw ▸ hzc)
            rw [ha0] at h1 h2
            rw [le_antisymm h1.2 h1.1, le_antisymm h2.2 h2.1]
          by_cases hxc : x.val.1 = c i.val
          · exact key x y hxy hxc
          · have hyc : y.val.1 ≠ c i.val := fun h ↦ hxc (hxy.trans h)
            rw [(x.property i).1 hxc, (y.property i).1 hyc]
            exact congrArg (fun z ↦ R.u (fun n ↦ s n i.val) (dist z (c i.val))) hxy
        intro ε hε
        obtain ⟨δ, hδ, hmod⟩ := exists_modulus (f := π) hπ (ε := ε) fun x y h ↦ by
          rw [hinj h, dist_self]; exact hε
        obtain ⟨f, hf, hfib⟩ := snake_pseudoArc δ hδ
        exact ⟨f ∘ π, hf.comp hπ, fun x y h ↦ hmod x y (hfib _ _ h)⟩
    · push Not at hzero
      obtain ⟨i₀, hi₀⟩ := hzero
      obtain ⟨p, -, hmax⟩ := Finset.exists_max_image Finset.univ a ⟨i₀, Finset.mem_univ _⟩
      have hp : 0 < a p := lt_of_lt_of_le (Nat.pos_of_ne_zero hi₀) (hmax i₀ (Finset.mem_univ _))
      set a' := update a p (a p - 1) with ha'
      have hap : a' p = a p - 1 := update_self ..
      have hane : ∀ i ≠ p, a' i = a i := fun i hi ↦ update_of_ne hi ..
      have hsum : ∑ i, a' i < d := by
        rw [← had]
        refine Finset.sum_lt_sum (fun i _ ↦ ?_) ⟨p, Finset.mem_univ _, by rw [hap]; omega⟩
        by_cases hi : i = p
        · rw [hi, hap]; omega
        · rw [hane i hi]
      have hsp' : ∀ i j, a' i ≤ a' j + 1 := by
        intro i j
        have h1 := hspread i j
        have h2 := hspread p j
        have h3 := hmax i (Finset.mem_univ _)
        by_cases hi : i = p <;> by_cases hj : j = p
        · rw [hi, hj]; omega
        · rw [hi, hap, hane j hj]; omega
        · rw [hj, hap, hane i hi]; omega
        · rw [hane i hi, hane j hj]; exact h1
      have hblock : Block R c m b a := exists_block hb hc a p hp
        (fun i ↦ hmax i (Finset.mem_univ _)) (ih _ hsum a' rfl hsp')
      -- alternate forcing blocks and excursions
      set A := a p with hA
      intro s₀ k h00 h0k
      let Inv : (ℕ → ℕ → ℝ) → ℕ → Prop := fun s k' ↦ k ≤ k' ∧ (∀ n ≤ k, s n = s₀ n) ∧
        (∀ i < m, s k' i = 0) ∧ (∀ n, k ≤ n → n ≤ k' → RowOK m b a (s n)) ∧
        (∀ n, k ≤ n → n < k' → StepOK m b (s n) (s (n + 1)))
      let Φ : ℕ → (ℕ → ℕ → ℝ) → ℕ → (ℕ → ℕ → ℝ) → ℕ → Prop := fun j _ k₁ s' k₂ ↦
        ∃ l, k₁ < l ∧ l + (2 * A + 1) = k₂ ∧ (∀ i < m, s' l i = 0) ∧
          (∀ i : Fin m, s' (l + A) i.val = (a i : ℝ) * b) ∧
          ∀ s : ℕ → ℕ → ℝ, (∀ n ≤ l, ∀ i < m, s n i = s' n i) → Good m b a k₁ s →
            Rec m b a s → ∃ T : Y R c m b s a → ℝ, Continuous T ∧
              ∀ x y, T x = T y → dist x y < 1 / (j + 1 : ℝ)
      have hAa : ∀ i, a i ≤ A := fun i ↦ hmax i (Finset.mem_univ _)
      have step : ∀ j s k₁, Inv s k₁ → ∃ s' k₂, k₁ < k₂ ∧ (∀ n ≤ k₁, s' n = s n) ∧ Inv s' k₂ ∧
          Φ j s k₁ s' k₂ := by
        rintro j s k₁ ⟨hk, hs0, hz, hrow, hstep⟩
        have h0 : ∀ i < m, s 0 i = 0 := fun i hi ↦ by
          rw [hs0 0 (Nat.zero_le _)]; exact h00 i hi
        obtain ⟨s₁, l, hl, hag, hzl, hrow1, hstep1, hforce⟩ :=
          hblock s k₁ h0 hz (1 / (j + 1 : ℝ)) (by positivity)
        let e : ℕ → ℕ → ℝ := fun t i ↦
          if h : i < m then (tri A t (a ⟨i, h⟩) : ℝ) * b else 0
        set s' : ℕ → ℕ → ℝ := fun n ↦ if n ≤ l then s₁ n else e (n - l) with hs'
        have hle : ∀ n ≤ l, s' n = s₁ n := fun n hn ↦ ite_eq_left hn
        have he : ∀ n ≥ l, ∀ i : Fin m, s' n i.val = (tri A (n - l) (a i) : ℝ) * b := by
          intro n hn i
          rcases hn.lt_or_eq with h | h
          · simp only [hs', ite_eq_right (not_le.mpr h), e, dite_eq_left i.isLt, Fin.eta]
          · have : tri A (n - l) (a i) = 0 := by simp [tri, h]
            rw [hle n h.ge, ← h, hzl i.val i.isLt, show tri A (l - l) (a i) = 0 by
              simp [tri]]
            simp
        have herow : ∀ n ≥ l, RowOK m b a (s' n) := by
          intro n hn i
          rw [he n hn i]
          refine ⟨⟨mul_nonneg (Nat.cast_nonneg _) hb, mul_le_mul_of_nonneg_right
            (Nat.cast_le.mpr (min_le_right _ _)) hb⟩, fun j' ↦ ?_⟩
          rw [he n hn j']
          have h1 := hspread i j'
          have h2 := hspread j' i
          exact abs_natCast_sub_le (by unfold tri; omega) (by unfold tri; omega) hb
        have hestep : ∀ n ≥ l, StepOK m b (s' n) (s' (n + 1)) := by
          intro n hn i hi
          rw [he n hn ⟨i, hi⟩, he (n + 1) (by omega) ⟨i, hi⟩]
          exact abs_natCast_sub_le (by unfold tri; omega) (by unfold tri; omega) hb
        set k₂ := l + (2 * A + 1) with hk2
        have hkk : k₁ < k₂ := by omega
        have hag' : ∀ n ≤ k₁, s' n = s n := fun n hn ↦ by rw [hle n (by omega), hag n hn]
        refine ⟨s', k₂, hkk, hag', ⟨by omega, fun n hn ↦ ?_, fun i hi ↦ ?_, fun n hn hn' ↦ ?_,
          fun n hn hn' ↦ ?_⟩, l, hl, rfl, fun i hi ↦ ?_, fun i ↦ ?_, fun t ht hg hr ↦ ?_⟩
        · rw [hag' n (by omega), hs0 n hn]
        · rw [he k₂ (by omega) ⟨i, hi⟩]
          have : tri A (k₂ - l) (a ⟨i, hi⟩) = 0 := by
            unfold tri; omega
          rw [this]; simp
        · rcases le_total n k₁ with h | h
          · rw [hag' n h]; exact hrow n hn h
          · rcases le_total n l with h' | h'
            · rw [hle n h']; exact hrow1 n h h'
            · exact herow n h'
        · rcases Nat.lt_or_ge n k₁ with h | h
          · rw [hag' n h.le, hag' (n + 1) h]; exact hstep n hn h
          · rcases Nat.lt_or_ge n l with h' | h'
            · rw [hle n h'.le, hle (n + 1) h']; exact hstep1 n h h'
            · exact hestep n h'
        · rw [hle l le_rfl]; exact hzl i hi
        · rw [he (l + A) (by omega) i]
          have : tri A (l + A - l) (a i) = a i := by
            have := hAa i
            unfold tri; omega
          rw [this]
        · exact hforce t (fun n hn i hi ↦ by rw [ht n hn i hi, hle n hn]) hg hr
      have hInv0 : Inv s₀ k := ⟨le_rfl, fun _ _ ↦ rfl, h0k,
        fun n h1 h2 i ↦ by
          have : n = k := le_antisymm h2 h1
          rw [this, h0k i.val i.isLt]
          refine ⟨⟨le_rfl, mul_nonneg (Nat.cast_nonneg _) hb⟩, fun j ↦ ?_⟩
          rw [h0k j.val j.isLt]
          simpa using hb,
        fun n h1 h2 ↦ absurd h2 (not_lt.mpr h1)⟩
      obtain ⟨S, K, s, hS0, hK0, hK, hInv, hΦ, hagree⟩ := exists_limit Inv Φ step s₀ k hInv0
      have hsk : ∀ n ≤ k, s n = s₀ n := fun n hn ↦ by
        rw [hagree 0 n (by rw [hK0]; exact hn), hS0]
      have hkK : ∀ j, k ≤ K j := fun j ↦ (hInv j).1
      have hgood : ∀ j, Good m b a (K j) s := by
        intro j
        refine ⟨fun i hi ↦ ?_, fun i hi ↦ ?_, fun n hn ↦ ?_, fun n hn ↦ ?_⟩
        · rw [hsk 0 (Nat.zero_le _)]; exact h00 i hi
        · rw [hagree j (K j) le_rfl]; exact (hInv j).2.2.1 i hi
        · have hn' : n ≤ K (n + 1) := (Nat.le_succ n).trans (hK.id_le _)
          rw [hagree (n + 1) n hn']
          exact (hInv (n + 1)).2.2.2.1 n ((hkK j).trans hn) hn'
        · have hn' : n + 1 ≤ K (n + 1) := hK.id_le _
          rw [hagree (n + 1) n (by omega), hagree (n + 1) (n + 1) hn']
          exact (hInv (n + 1)).2.2.2.2 n ((hkK j).trans hn) (by omega)
      have hgoodk : Good m b a k s := by
        have h := hgood 0
        rwa [hK0] at h
      have hrec : Rec m b a s := by
        constructor
        · intro N
          have hN : N ≤ K N := hK.id_le N
          refine ⟨K N, hN, fun i hi ↦ ?_⟩
          rw [hagree N (K N) le_rfl]
          exact (hInv N).2.2.1 i hi
        · intro N
          obtain ⟨l, h1, h2, -, h4, -⟩ := hΦ N
          have hN : N ≤ K N := hK.id_le N
          refine ⟨l + A, by omega, fun i ↦ ?_⟩
          rw [hagree (N + 1) (l + A) (by omega)]
          exact h4 i
      refine ⟨s, hsk, hgoodk, hrec, fun ε hε ↦ ?_⟩
      obtain ⟨j, hj⟩ := exists_nat_one_div_lt hε
      obtain ⟨l, h1, h2, -, -, h5⟩ := hΦ j
      obtain ⟨T, hT, hfib⟩ := h5 s (fun n hn i _ ↦ by rw [hagree (j + 1) n (by omega)])
        (hgood j) hrec
      exact ⟨T, hT, fun x y h ↦ (hfib x y h).trans hj⟩

/-! ### The group and the limit space -/

/-- Countably many homeomorphisms of the pseudo-arc compress every nonempty open set. -/
private theorem exists_group : ∃ E : ℕ → P ≃ₜ P, (∀ i, ∃ j, E j = (E i)⁻¹) ∧
    (∀ i j, ∃ l, E l = E i * E j) ∧
    ∀ V : Set P, IsOpen V → V.Nonempty → ∃ i, ∀ x, x ∉ V → E i x ∈ V := by
  classical
  have hB := TopologicalSpace.isBasis_countableBasis P
  have hBc := TopologicalSpace.countable_countableBasis P
  have hBne : (countableBasis P).Nonempty := by
    obtain ⟨x⟩ : Nonempty P := inferInstance
    obtain ⟨V, hV, -⟩ := hB.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    exact ⟨V, hV⟩
  obtain ⟨β, hβ⟩ := hBc.exists_eq_range hBne
  have hopen : ∀ n, IsOpen (β n) := fun n ↦ hB.isOpen (hβ ▸ mem_range_self n)
  have hne : ∀ n, (β n).Nonempty := fun n ↦
    nonempty_of_mem_countableBasis (hβ ▸ mem_range_self n)
  choose γ hγ using fun n ↦ exists_compression (hopen n) (hne n)
  set F := FreeGroup.lift γ with hF
  obtain ⟨w, hw⟩ := exists_surjective_nat (FreeGroup ℕ)
  refine ⟨fun n ↦ F (w n), fun i ↦ ?_, fun i j ↦ ?_, fun V hV hVne ↦ ?_⟩
  · obtain ⟨j, hj⟩ := hw (w i)⁻¹
    exact ⟨j, by dsimp only; rw [hj, map_inv]⟩
  · obtain ⟨l, hl⟩ := hw (w i * w j)
    exact ⟨l, by dsimp only; rw [hl, map_mul]⟩
  · obtain ⟨x, hx⟩ := hVne
    obtain ⟨W, hW, -, hWV⟩ := hB.exists_subset_of_mem_open hx hV
    rw [hβ] at hW
    obtain ⟨n, rfl⟩ := hW
    obtain ⟨i, hi⟩ := hw (FreeGroup.of n)
    refine ⟨i, fun y hy ↦ ?_⟩
    have : F (w i) = γ n := by rw [hi, hF, FreeGroup.lift_apply_of]
    dsimp only
    rw [this]
    exact hWV (hγ n y fun h ↦ hy (hWV h))

/-- Radii adapted to countably many homeomorphisms. -/
private theorem exists_radii (E : ℕ → P ≃ₜ P) : ∃ R : Radii, ∀ n, ∀ i ≤ n, ∀ x y : P,
    dist x y ≤ R.r (n + 1) → dist (E i x) (E i y) < R.r n := by
  have next : ∀ (n : ℕ) (t : {t : ℝ // 0 < t}), ∃ t' : {t : ℝ // 0 < t}, t'.val ≤ t.val / 2 ∧
      ∀ i ≤ n, ∀ x y : P, dist x y ≤ t'.val → dist (E i x) (E i y) < t.val := by
    intro n t
    have h : ∀ i, ∃ δ > 0, ∀ x y : P, dist x y < δ → dist (E i x) (E i y) < t.val := by
      intro i
      obtain ⟨δ, hδ, h⟩ := Metric.uniformContinuous_iff.mp
        (CompactSpace.uniformContinuous_of_continuous (E i).continuous) t.val t.property
      exact ⟨δ, hδ, fun x y hxy ↦ h hxy⟩
    choose δ hδ h using h
    have hne : (Finset.range (n + 1)).Nonempty := ⟨0, Finset.mem_range.mpr (Nat.succ_pos _)⟩
    set μ := (Finset.range (n + 1)).inf' hne δ with hμ
    have hμ0 : 0 < μ := (Finset.lt_inf'_iff hne).mpr fun i _ ↦ hδ i
    have ht := t.property
    refine ⟨⟨min (t.val / 2) (μ / 2), lt_min (half_pos ht) (half_pos hμ0)⟩, min_le_left _ _,
      fun i hi x y hxy ↦ h i x y ?_⟩
    have h1 : μ ≤ δ i := Finset.inf'_le δ (Finset.mem_range.mpr (by omega))
    have h2 : dist x y ≤ μ / 2 := hxy.trans (min_le_right _ _)
    linarith
  choose f hf1 hf2 using next
  let T : ℕ → {t : ℝ // 0 < t} := fun n ↦ Nat.rec ⟨1, one_pos⟩ f n
  exact ⟨⟨fun n ↦ (T n).val, rfl, fun n ↦ (T n).property, fun n ↦ hf1 n (T n)⟩,
    fun n ↦ hf2 n (T n)⟩

/-- A nearby row value controls the interpolation across three bands. -/
private theorem Radii.u_near (R : Radii) (s : ℕ → ℝ) {n : ℕ} {t β : ℝ}
    (h1 : R.r (n + 3) ≤ t) (h2 : t ≤ R.r n)
    (hs : ∀ k, n ≤ k → k ≤ n + 2 → |s (k + 1) - s k| ≤ β) :
    |R.u s t - s (n + 1)| ≤ 2 * β := by
  have key : ∀ k, n ≤ k → k ≤ n + 2 → R.r (k + 1) ≤ t → t ≤ R.r k →
      |R.u s t - s (n + 1)| ≤ 2 * β := by
    intro k hk hk' h3 h4
    rw [R.u_band s h3 h4]
    have hl := R.lam_mem k t
    have h5 := hs k hk hk'
    have hβ : 0 ≤ β := (abs_nonneg _).trans h5
    have h6 : |(s (k + 1) - s k) * R.lam k t| ≤ β := by
      rw [abs_mul, abs_of_nonneg hl.1]
      exact (mul_le_of_le_one_right (abs_nonneg _) hl.2).trans h5
    have h7 : |s k - s (n + 1)| ≤ β := by
      obtain rfl | rfl | rfl : k = n ∨ k = n + 1 ∨ k = n + 2 := by omega
      · rw [abs_sub_comm]; exact hs k le_rfl (by omega)
      · simpa using hβ
      · exact hs (n + 1) (by omega) (by omega)
    calc |s k + (s (k + 1) - s k) * R.lam k t - s (n + 1)|
        = |(s k - s (n + 1)) + (s (k + 1) - s k) * R.lam k t| := by ring_nf
      _ ≤ |s k - s (n + 1)| + |(s (k + 1) - s k) * R.lam k t| := abs_add_le _ _
      _ ≤ 2 * β := by linarith
  rcases le_total (R.r (n + 1)) t with h | h
  · exact key n le_rfl (by omega) h h2
  · rcases le_total (R.r (n + 2)) t with h' | h'
    · exact key (n + 1) (by omega) (by omega) h' h
    · exact key (n + 2) (by omega) le_rfl h1 h'

/-- A countable dense orbit, enumerated, with dense complement. -/
private theorem exists_orbit (E : ℕ → P ≃ₜ P) (hinv : ∀ i, ∃ j, E j = (E i)⁻¹)
    (hmul : ∀ i j, ∃ l, E l = E i * E j)
    (hcomp : ∀ V : Set P, IsOpen V → V.Nonempty → ∃ i, ∀ x, x ∉ V → E i x ∈ V) :
    ∃ c : ℕ → P, Injective c ∧ (∀ n i, ∃ j, c j = E n (c i)) ∧ Dense (range c)ᶜ := by
  classical
  obtain ⟨p₀⟩ : Nonempty P := inferInstance
  set D : Set P := range fun i ↦ E i p₀ with hD
  have hDdense : Dense D := by
    refine dense_iff_inter_open.mpr fun V hV hVne ↦ ?_
    by_cases hp : p₀ ∈ V
    · obtain ⟨v, hv⟩ := hVne
      obtain ⟨i, hi⟩ := hcomp V hV ⟨v, hv⟩
      obtain ⟨j, hj⟩ := hinv i
      obtain ⟨l, hl⟩ := hmul i j
      refine ⟨p₀, hp, l, ?_⟩
      change E l p₀ = p₀
      rw [hl, hj, mul_inv_cancel]
      rfl
    · obtain ⟨i, hi⟩ := hcomp V hV hVne
      exact ⟨E i p₀, hi p₀ hp, i, rfl⟩
  have hDinf : D.Infinite := by
    intro hfin
    have : D = univ := by rw [← hfin.isClosed.closure_eq, hDdense.closure_eq]
    have : (univ : Set P).Finite := this ▸ hfin
    have : Finite P := finite_univ_iff.mp this
    exact not_isOpen_singleton p₀ (isOpen_discrete _)
  have hDc : D.Countable := countable_range _
  have : Countable D := hDc.to_subtype
  have : Infinite D := hDinf.to_subtype
  obtain ⟨den⟩ := nonempty_denumerable D
  set en : D ≃ ℕ := Denumerable.eqv D with hen
  set c : ℕ → P := fun i ↦ (en.symm i).val with hcdef
  have hc : Injective c := fun i j h ↦ en.symm.injective (Subtype.ext h)
  have hcD : ∀ i, c i ∈ D := fun i ↦ (en.symm i).property
  have hDc' : Dense Dᶜ := by
    have : ⋂ x ∈ D, ({x}ᶜ : Set P) = Dᶜ := by
      ext y
      simp only [mem_iInter, mem_compl_iff, mem_singleton_iff]
      exact ⟨fun h hy ↦ h y hy rfl, fun h x hx hxy ↦ h (hxy ▸ hx)⟩
    rw [← this]
    exact dense_biInter_of_isOpen (fun _ _ ↦ isClosed_singleton.isOpen_compl) hDc
      fun x _ ↦ dense_compl_singleton x
  have hrange : range c = D := by
    refine Subset.antisymm (range_subset_iff.mpr hcD) fun x hx ↦ ⟨en ⟨x, hx⟩, ?_⟩
    simp [hcdef]
  refine ⟨c, hc, fun n i ↦ ?_, hrange ▸ hDc'⟩
  obtain ⟨l, hl⟩ := hcD i
  obtain ⟨t, ht⟩ := hmul n l
  have hmem : E n (c i) ∈ D := ⟨t, by
    change E t p₀ = E n (c i)
    rw [ht, ← hl]; rfl⟩
  obtain ⟨j, hj⟩ : E n (c i) ∈ range c := by rw [hrange]; exact hmem
  exact ⟨j, hj⟩

/-- The properties of the global sequence of rows. -/
private structure Rows (s : ℕ → ℕ → ℝ) : Prop where
  zero : ∀ i, s 0 i = 0
  mem : ∀ n i, s n i ∈ Icc (0 : ℝ) 1
  fine : ∀ q : ℕ, ∃ N, ∀ n ≥ N, (∀ i l, |s n i - s n l| ≤ 1 / (q + 1 : ℝ)) ∧
    ∀ i, |s (n + 1) i - s n i| ≤ 1 / (q + 1 : ℝ)
  zeros : ∀ N, ∃ n ≥ N, ∀ i, s n i = 0
  ones : ∀ N, ∃ n ≥ N, ∀ i, s n i = 1

private theorem exists_rows (R : Radii) (c : ℕ → P) (hc : Injective c) :
    ∃ s : ℕ → ℕ → ℝ, Rows s ∧ ∀ j : ℕ,
      ∃ T : Y R c (j + 1) (1 / (j + 1 : ℝ)) s (fun _ ↦ j + 1) → ℝ, Continuous T ∧
        ∀ x y, T x = T y → dist x y < 1 / (j + 1 : ℝ) := by
  classical
  let Inv : (ℕ → ℕ → ℝ) → ℕ → Prop := fun s k ↦ (∀ i, s 0 i = 0) ∧ (∀ i, s k i = 0) ∧
    ∀ n ≤ k, ∀ i, s n i ∈ Icc (0 : ℝ) 1
  let Φ : ℕ → (ℕ → ℕ → ℝ) → ℕ → (ℕ → ℕ → ℝ) → ℕ → Prop := fun j _ k₁ s' k₂ ↦
    (∀ n, k₁ ≤ n → n ≤ k₂ → ∀ i l, |s' n i - s' n l| ≤ 1 / (j + 1 : ℝ)) ∧
    (∀ n, k₁ ≤ n → n < k₂ → ∀ i, |s' (n + 1) i - s' n i| ≤ 1 / (j + 1 : ℝ)) ∧
    ∃ l t, k₁ < l ∧ l < t ∧ t < k₂ ∧ (∀ i, s' t i = 1) ∧
      ∀ s : ℕ → ℕ → ℝ, (∀ n ≤ l, ∀ i < j + 1, s n i = s' n i) →
        Good (j + 1) (1 / (j + 1 : ℝ)) (fun _ ↦ j + 1) k₁ s →
        Rec (j + 1) (1 / (j + 1 : ℝ)) (fun _ ↦ j + 1) s →
        ∃ T : Y R c (j + 1) (1 / (j + 1 : ℝ)) s (fun _ ↦ j + 1) → ℝ, Continuous T ∧
          ∀ x y, T x = T y → dist x y < 1 / (j + 1 : ℝ)
  have step : ∀ j s k, Inv s k → ∃ s' k', k < k' ∧ (∀ n ≤ k, s' n = s n) ∧ Inv s' k' ∧
      Φ j s k s' k' := by
    rintro j s k ⟨h0, hk, hrange⟩
    set m := j + 1 with hm
    set b : ℝ := 1 / (j + 1 : ℝ) with hbdef
    have hb : 0 ≤ b := by positivity
    have hmb : (m : ℝ) * b = 1 := by
      rw [hm, hbdef]; push_cast; field_simp
    set a : Fin m → ℕ := fun _ ↦ m with ha
    set p : Fin m := ⟨0, Nat.succ_pos _⟩ with hp
    have hext : Ext R c m b (update a p (a p - 1)) := by
      refine ext_all hb hc _ _ rfl fun i l ↦ ?_
      have key : ∀ i, m - 1 ≤ update a p (a p - 1) i ∧ update a p (a p - 1) i ≤ m := by
        intro i
        by_cases hi : i = p
        · rw [hi, update_self]; change m - 1 ≤ m - 1 ∧ m - 1 ≤ m; omega
        · rw [update_of_ne hi]; change m - 1 ≤ m ∧ m ≤ m; omega
      have := key i
      have := key l
      omega
    have hblock : Block R c m b a := exists_block hb hc a p (Nat.succ_pos _) (fun _ ↦ le_rfl)
      hext
    obtain ⟨s₁, l, hl, hag, hzl, hrow, hstp, hforce⟩ :=
      hblock s k (fun i _ ↦ h0 i) (fun i _ ↦ hk i) b (by positivity)
    set s' : ℕ → ℕ → ℝ := fun n i ↦
      if n ≤ k then s n i
      else if n ≤ l then (if i < m then s₁ n i else s₁ n 0)
      else (tri m (n - l) m : ℝ) * b with hs'
    have hA : ∀ n ≤ k, s' n = s n := fun n hn ↦ funext fun i ↦ ite_eq_left hn
    have hB : ∀ n, k ≤ n → n ≤ l → ∀ i, s' n i = s₁ n (if i < m then i else 0) := by
      intro n h1 h2 i
      rcases h1.lt_or_eq with h | h
      · simp only [hs', ite_eq_right (not_le.mpr h), ite_eq_left h2]
        split_ifs <;> rfl
      · rw [hA n h.ge, hag n h.ge, ← h, hk i, hk]
    have hC : ∀ n ≥ l, ∀ i, s' n i = (tri m (n - l) m : ℝ) * b := by
      intro n hn i
      rcases hn.lt_or_eq with h | h
      · simp only [hs', ite_eq_right (not_le.mpr (hl.trans h)), ite_eq_right (not_le.mpr h)]
      · rw [hB n (by omega) h.ge, ← h, show tri m (l - l) m = 0 by simp [tri]]
        rw [hzl _ (by split_ifs <;> omega)]
        simp
    have hidx : ∀ i, (if i < m then i else 0) < m := fun i ↦ by split_ifs <;> omega
    have htri01 : ∀ t, (tri m t m : ℝ) * b ∈ Icc (0 : ℝ) 1 := by
      intro t
      refine ⟨mul_nonneg (Nat.cast_nonneg _) hb, ?_⟩
      rw [← hmb]
      exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (min_le_right _ _)) hb
    set k' := l + (2 * m + 1) with hk'
    have hrows : ∀ n, k ≤ n → ∀ i, s' n i ∈ Icc (0 : ℝ) 1 := by
      intro n hn i
      rcases le_total n l with h | h
      · rw [hB n hn h]
        have := (hrow n hn h ⟨_, hidx i⟩).1
        dsimp only [ha] at this
        rwa [hmb] at this
      · rw [hC n h]; exact htri01 _
    refine ⟨s', k', by omega, hA, ⟨fun i ↦ ?_, fun i ↦ ?_, fun n hn i ↦ ?_⟩,
      fun n hn hn' i i' ↦ ?_, fun n hn hn' i ↦ ?_, l, l + m, hl, by omega, by omega,
      fun i ↦ ?_, fun t ht hg hr ↦ ?_⟩
    · rw [hA 0 (Nat.zero_le _)]; exact h0 i
    · rw [hC k' (by omega), show tri m (k' - l) m = 0 by unfold tri; omega]
      simp
    · rcases le_total n k with h | h
      · rw [hA n h]; exact hrange n h i
      · exact hrows n h i
    · rcases le_total n l with h | h
      · rw [hB n hn h, hB n hn h]
        exact (hrow n hn h ⟨_, hidx i⟩).2 ⟨_, hidx i'⟩
      · rw [hC n h, hC n h, sub_self, abs_zero]; exact hb
    · rcases Nat.lt_or_ge n l with h | h
      · rw [hB n hn h.le, hB (n + 1) (by omega) h]
        exact hstp n hn h _ (hidx i)
      · rw [hC n h, hC (n + 1) (by omega)]
        exact abs_natCast_sub_le (by unfold tri; omega) (by unfold tri; omega) hb
    · rw [hC (l + m) (by omega), show tri m (l + m - l) m = m by unfold tri; omega, hmb]
    · refine hforce t (fun n hn i hi ↦ ?_) hg hr
      rw [ht n hn i hi]
      rcases le_total n k with h | h
      · rw [hA n h, hag n h]
      · rw [hB n h hn, ite_eq_left hi]
  obtain ⟨S, K, s, hS0, hK0, hK, hInv, hΦ, hagree⟩ :=
    exists_limit Inv Φ step 0 0 ⟨fun _ ↦ rfl, fun _ ↦ rfl, fun _ _ _ ↦ by simp⟩
  have hsub : ∀ j n, n ≤ K j → ∀ i, s n i = S j n i := fun j n hn i ↦ by rw [hagree j n hn]
  have hsK : ∀ j i, s (K j) i = 0 := fun j i ↦ by
    rw [hsub j _ le_rfl]; exact (hInv j).2.1 i
  have hs0 : ∀ i, s 0 i = 0 := fun i ↦ by
    have := hsK 0 i
    rwa [hK0] at this
  have hs01 : ∀ n i, s n i ∈ Icc (0 : ℝ) 1 := fun n i ↦ by
    have hn : n ≤ K n := hK.id_le n
    rw [hsub n n hn]; exact (hInv n).2.2 n hn i
  -- rows beyond the `j`th stage are fine to within `1 / (j + 1)`
  have hfine : ∀ j n, K j ≤ n → (∀ i l, |s n i - s n l| ≤ 1 / (j + 1 : ℝ)) ∧
      ∀ i, |s (n + 1) i - s n i| ≤ 1 / (j + 1 : ℝ) := by
    intro j n hn
    obtain ⟨j', hj', h1, h2⟩ := exists_block_index hK hn
    have hle : (1 : ℝ) / (j' + 1) ≤ 1 / (j + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hj')
    obtain ⟨hsp, hst, -⟩ := hΦ j'
    refine ⟨fun i l ↦ ?_, fun i ↦ ?_⟩
    · rw [hsub (j' + 1) n h2.le, hsub (j' + 1) n h2.le]
      exact (hsp n h1 h2.le i l).trans hle
    · rw [hsub (j' + 1) n h2.le, hsub (j' + 1) (n + 1) h2]
      exact (hst n h1 h2 i).trans hle
  have hzeros : ∀ N, ∃ n ≥ N, ∀ i, s n i = 0 := fun N ↦ ⟨K N, hK.id_le N, hsK N⟩
  have hones : ∀ N, ∃ n ≥ N, ∀ i, s n i = 1 := by
    intro N
    obtain ⟨-, -, l, t, h1, h2, h3, h4, -⟩ := hΦ N
    have hN' : N ≤ K N := hK.id_le N
    refine ⟨t, by omega, fun i ↦ ?_⟩
    rw [hsub (N + 1) t h3.le]; exact h4 i
  refine ⟨s, ⟨hs0, hs01, fun q ↦ ⟨K q, hfine q⟩, hzeros, hones⟩, fun j ↦ ?_⟩
  have h1 : ((j + 1 : ℕ) : ℝ) * (1 / (j + 1 : ℝ)) = 1 := by push_cast; field_simp
  have hgoodj : Good (j + 1) (1 / (j + 1 : ℝ)) (fun _ ↦ j + 1) (K j) s := by
    refine ⟨fun i _ ↦ hs0 i, fun i _ ↦ hsK j i, fun n hn i ↦ ⟨?_, fun l ↦ ?_⟩,
      fun n hn i _ ↦ (hfine j n hn).2 i⟩
    · rw [h1]; exact hs01 n i.val
    · exact (hfine j n hn).1 i.val l.val
  have hrecj : Rec (j + 1) (1 / (j + 1 : ℝ)) (fun _ ↦ j + 1) s := by
    constructor
    · intro N
      obtain ⟨n, hn, h⟩ := hzeros N
      exact ⟨n, hn, fun i _ ↦ h i⟩
    · intro N
      obtain ⟨n, hn, h⟩ := hones N
      exact ⟨n, hn, fun i ↦ by rw [h1]; exact h i.val⟩
  obtain ⟨-, -, l, t, h2, h3, h4, -, hforce⟩ := hΦ j
  exact hforce s (fun n hn i _ ↦ hsub (j + 1) n (by omega) i) hgoodj hrecj

private theorem Rows.tame {s : ℕ → ℕ → ℝ} (h : Rows s) : Tame s (1 : ℕ → ℝ) :=
  ⟨h.zero, fun _ ↦ zero_le_one, fun i ↦ ⟨0, fun n _ ↦ h.mem n i⟩⟩

private theorem Rows.recur {s : ℕ → ℕ → ℝ} (h : Rows s) : Recur s (1 : ℕ → ℝ) := by
  intro i
  constructor
  · intro N
    obtain ⟨n, hn, h⟩ := h.zeros N
    exact ⟨n, hn, h i⟩
  · intro N
    obtain ⟨n, hn, h⟩ := h.ones N
    exact ⟨n, hn, h i⟩

/-- The finite projections give small-fibre functions on the limit space. -/
private theorem snake_limit (R : Radii) (c : ℕ → P) (s : ℕ → ℕ → ℝ)
    (hforce : ∀ j : ℕ,
      ∃ T : Y R c (j + 1) (1 / (j + 1 : ℝ)) s (fun _ ↦ j + 1) → ℝ, Continuous T ∧
        ∀ x y, T x = T y → dist x y < 1 / (j + 1 : ℝ))
    {X : Type*} [MetricSpace X] [CompactSpace X] (e : X → P × (ℕ → ℝ)) (he : Continuous e)
    (hei : Injective e) (hX : ∀ x, e x ∈ graph R c s 1) :
    Snake X := by
  let π : ∀ j : ℕ, X → Y R c (j + 1) (1 / (j + 1 : ℝ)) s (fun _ ↦ j + 1) := fun j x ↦
    ⟨((e x).1, fun i ↦ (e x).2 i.val), fun i ↦ by
      have h := hX x i.val
      refine ⟨h.1, fun hc ↦ ?_⟩
      have h1 : ((j + 1 : ℕ) : ℝ) * (1 / (j + 1 : ℝ)) = 1 := by push_cast; field_simp
      dsimp only
      rw [h1]
      exact h.2 hc⟩
  have hπc : ∀ j, Continuous (π j) := by
    intro j
    refine Continuous.subtype_mk (Continuous.prodMk ?_ (continuous_pi fun i ↦ ?_)) _
    · exact continuous_fst.comp he
    · exact (continuous_apply i.val).comp (continuous_snd.comp he)
  intro ε hε
  let d : ℕ → X × X → ℝ := fun j q ↦ dist (π j q.1) (π j q.2)
  have hdm : ∀ q, Monotone fun j ↦ d j q := by
    intro q i j hij
    change max (dist (e q.1).1 (e q.2).1)
        (dist (fun l : Fin (i + 1) ↦ (e q.1).2 l.val) (fun l : Fin (i + 1) ↦ (e q.2).2 l.val)) ≤
      max (dist (e q.1).1 (e q.2).1)
        (dist (fun l : Fin (j + 1) ↦ (e q.1).2 l.val) (fun l : Fin (j + 1) ↦ (e q.2).2 l.val))
    refine max_le_max le_rfl ((dist_pi_le_iff dist_nonneg).mpr fun l ↦ ?_)
    exact dist_le_pi_dist (fun l : Fin (j + 1) ↦ (e q.1).2 l.val)
      (fun l : Fin (j + 1) ↦ (e q.2).2 l.val) ⟨l.val, by omega⟩
  set F : Set (X × X) := {q | ε ≤ dist q.1 q.2} with hF
  have hFc : IsCompact F := (isClosed_le continuous_const continuous_dist).isCompact
  let U : ℕ → Set (X × X) := fun j ↦ {q | 1 / (j + 1 : ℝ) < d j q}
  have hUo : ∀ j, IsOpen (U j) := fun j ↦ isOpen_lt continuous_const
    (((hπc j).comp continuous_fst).dist ((hπc j).comp continuous_snd))
  have hUm : Monotone U := by
    intro i j hij q hq
    refine lt_of_le_of_lt ?_ (lt_of_lt_of_le hq (hdm q hij))
    exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hij)
  have hcov : F ⊆ ⋃ j, U j := by
    intro q hq
    have hne : q.1 ≠ q.2 := fun h ↦ by
      have : ε ≤ dist q.1 q.2 := hq
      rw [h, dist_self] at this
      exact hε.not_ge this
    have : ∃ i, 0 < d i q := by
      by_cases h1 : (e q.1).1 = (e q.2).1
      · have h2 : (e q.1).2 ≠ (e q.2).2 := fun h2 ↦ hne (hei (Prod.ext h1 h2))
        obtain ⟨i, hi⟩ := Function.ne_iff.mp h2
        refine ⟨i, dist_pos.mpr fun h ↦ hi ?_⟩
        exact congrFun (congrArg (fun z ↦ z.val.2) h) ⟨i, Nat.lt_succ_self _⟩
      · exact ⟨0, dist_pos.mpr fun h ↦ h1 (congrArg (fun z ↦ z.val.1) h)⟩
    obtain ⟨i, hi⟩ := this
    obtain ⟨j, hj⟩ := exists_nat_one_div_lt hi
    refine mem_iUnion.mpr ⟨max i j, ?_⟩
    refine lt_of_le_of_lt ?_ (lt_of_lt_of_le hj (hdm q (le_max_left i j)))
    exact one_div_le_one_div_of_le (by positivity)
      (by exact_mod_cast Nat.succ_le_succ (le_max_right i j))
  obtain ⟨M, hM⟩ := hFc.elim_directed_cover U hUo hcov hUm.directed_le
  obtain ⟨T, hT, hfib⟩ := hforce M
  refine ⟨T ∘ π M, hT.comp (hπc M), fun x y hxy ↦ ?_⟩
  by_contra hcon
  have hq : (x, y) ∈ U M := hM (show (x, y) ∈ F from not_lt.mp hcon)
  exact lt_irrefl _ (lt_trans hq (hfib _ _ hxy))

private theorem isChainable_of_snake {X : Type} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] (hsnake : Snake X) : IsChainableContinuum X := by
  refine ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    fun ε hε ↦ ?_⟩
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨f, hf, hfib⟩ := hsnake (min ε (dist x y)) (lt_min hε (dist_pos.mpr hxy))
  obtain ⟨u, -, hu⟩ := isCompact_univ.exists_isMinOn univ_nonempty hf.continuousOn
  obtain ⟨v, -, hv⟩ := isCompact_univ.exists_isMaxOn univ_nonempty hf.continuousOn
  have hlow : ∀ z, f u ≤ f z := fun z ↦ isMinOn_iff.mp hu z (mem_univ z)
  have hhigh : ∀ z, f z ≤ f v := fun z ↦ isMaxOn_iff.mp hv z (mem_univ z)
  have hlt : f u < f v := by
    refine lt_of_le_of_ne (hlow v) fun he ↦ ?_
    have : f x = f y := by
      linarith [hlow x, hhigh x, hlow y, hhigh y]
    exact (hfib x y this).not_ge (min_le_right _ _)
  have hpos : 0 < f v - f u := sub_pos.mpr hlt
  have hmem : ∀ z, (f z - f u) / (f v - f u) ∈ Icc (0 : ℝ) 1 := fun z ↦
    ⟨div_nonneg (sub_nonneg.mpr (hlow z)) hpos.le,
      (div_le_one hpos).mpr (sub_le_sub_right (hhigh z) _)⟩
  refine ⟨fun z ↦ ⟨_, hmem z⟩, ((hf.sub continuous_const).div_const _).subtype_mk _,
    fun t ↦ ?_, fun t x₁ x₂ h1 h2 ↦ ?_⟩
  · have h1 := t.property.1
    have h2 := mul_le_mul_of_nonneg_right t.property.2 hpos.le
    obtain ⟨z, hz⟩ := intermediate_value_univ u v hf
      (show f u + t.val * (f v - f u) ∈ Icc (f u) (f v) from
        ⟨le_add_of_nonneg_right (mul_nonneg h1 hpos.le), by linarith⟩)
    refine ⟨z, Subtype.ext ?_⟩
    change (f z - f u) / (f v - f u) = t.val
    rw [hz, add_sub_cancel_left, mul_div_cancel_right₀ _ hpos.ne']
  · have h := congrArg Subtype.val (h1.trans h2.symm)
    change (f x₁ - f u) / (f v - f u) = (f x₂ - f u) / (f v - f u) at h
    rw [div_left_inj₀ hpos.ne', sub_left_inj] at h
    exact (hfib x₁ x₂ h).trans_le (min_le_left _ _)

/-- A homeomorphism of the base permuting the centres and respecting the oscillations
asymptotically lifts to the graph. -/
private theorem exists_lift (R : Radii) (c : ℕ → P) (hc : Injective c) (s : ℕ → ℕ → ℝ)
    (g g' : P ≃ₜ P) (hg'g : ∀ x, g' (g x) = x) (hgg' : ∀ x, g (g' x) = x)
    (hσ' : ∀ i, ∃ j, c j = g' (c i))
    (hasym : ∀ i j, c j = g (c i) → ∀ η > 0, ∀ᶠ x in 𝓝 (c i), x ≠ c i →
      |R.u (fun n ↦ s n j) (dist (g x) (c j)) - R.u (fun n ↦ s n i) (dist x (c i))| < η) :
    ∃ F : C(graph R c s 1, graph R c s 1), (∀ y, (F y).val.1 = g y.val.1) ∧
      ∀ y : graph R c s 1, ∀ j i, c j = g (c i) → y.val.1 = c i →
        (F y).val.2 j = y.val.2 i := by
  classical
  choose σ' hσ'' using hσ'
  set G : (graph R c s 1) → P × (ℕ → ℝ) := fun y ↦ (g y.val.1, fun j ↦
    if g y.val.1 = c j then y.val.2 (σ' j)
    else R.u (fun n ↦ s n j) (dist (g y.val.1) (c j))) with hG
  have hpre : ∀ j x, g x = c j ↔ x = c (σ' j) := by
    intro j x
    rw [hσ'' j]
    exact ⟨fun h ↦ by rw [← h, hg'g], fun h ↦ by rw [h, hgg']⟩
  have hGmem : ∀ y : (graph R c s 1), G y ∈ (graph R c s 1) := by
    intro y j
    refine ⟨fun hne ↦ ite_eq_right hne, fun he ↦ ?_⟩
    have : (G y).2 j = y.val.2 (σ' j) := ite_eq_left he
    rw [this]
    exact (y.property (σ' j)).2 ((hpre j _).mp he)
  have hGc : Continuous G := by
    refine (g.continuous.comp (continuous_fst.comp continuous_subtypeVal)).prodMk
      (continuous_pi fun j ↦ ?_)
    set i := σ' j with hi
    have hji : c j = g (c i) := by rw [hi, hσ'' j, hgg']
    set Δ : P → ℝ := fun x ↦ if x = c i then 0 else
      R.u (fun n ↦ s n j) (dist (g x) (c j)) - R.u (fun n ↦ s n i) (dist x (c i)) with hΔ
    have hΔc : Continuous Δ := by
      refine continuous_iff_continuousAt.mpr fun x₀ ↦ ?_
      by_cases hx : x₀ = c i
      · rw [Metric.continuousAt_iff']
        intro η hη
        have h0 : Δ x₀ = 0 := ite_eq_left hx
        rw [h0, hx]
        filter_upwards [hasym i j hji η hη] with x h
        by_cases hxc : x = c i
        · simp [hΔ, hxc, hη]
        · have : Δ x = R.u (fun n ↦ s n j) (dist (g x) (c j)) -
              R.u (fun n ↦ s n i) (dist x (c i)) := ite_eq_right hxc
          rw [this, Real.dist_eq, sub_zero]
          exact h hxc
      · have hgx : g x₀ ≠ c j := fun h ↦ hx ((hpre j _).mp h)
        have h1 : ContinuousAt (fun x ↦ R.u (fun n ↦ s n j) (dist (g x) (c j))) x₀ :=
          ContinuousAt.comp (g := R.u fun n ↦ s n j) (R.continuousAt_u _ (dist_pos.mpr hgx))
            (g.continuous.dist continuous_const).continuousAt
        have h2 : ContinuousAt (fun x ↦ R.u (fun n ↦ s n i) (dist x (c i))) x₀ :=
          ContinuousAt.comp (g := R.u fun n ↦ s n i) (R.continuousAt_u _ (dist_pos.mpr hx))
            (continuous_id.dist continuous_const).continuousAt
        refine (h1.sub h2).congr ?_
        filter_upwards [isOpen_ne.mem_nhds hx] with x hxne
        exact (ite_eq_right hxne).symm
    have heq : (fun y : (graph R c s 1) ↦ (G y).2 j) = fun y ↦ y.val.2 i + Δ y.val.1 := by
      funext y
      by_cases hy : y.val.1 = c i
      · have h1 : (G y).2 j = y.val.2 i := ite_eq_left ((hpre j _).mpr hy)
        have h2 : Δ y.val.1 = 0 := ite_eq_left hy
        rw [h1, h2, add_zero]
      · have h1 : (G y).2 j = R.u (fun n ↦ s n j) (dist (g y.val.1) (c j)) :=
          ite_eq_right fun h ↦ hy ((hpre j _).mp h)
        have h2 : Δ y.val.1 = R.u (fun n ↦ s n j) (dist (g y.val.1) (c j)) -
            R.u (fun n ↦ s n i) (dist y.val.1 (c i)) := ite_eq_right hy
        rw [h1, h2, (y.property i).1 hy]
        ring
    rw [heq]
    exact ((continuous_apply i).comp (continuous_snd.comp continuous_subtypeVal)).add
      (hΔc.comp (continuous_fst.comp continuous_subtypeVal))
  refine ⟨⟨fun y ↦ ⟨G y, hGmem y⟩, hGc.subtype_mk _⟩, fun _ ↦ rfl, fun y j i hji hy ↦ ?_⟩
  have h1 : g y.val.1 = c j := by rw [hy, hji]
  have h2 : σ' j = i := hc (by rw [hσ'' j, hji, hg'g])
  change (G y).2 j = _
  rw [← h2]
  exact ite_eq_left h1

/-- Every nonempty open subset of the graph contains a whole fibre. -/
private theorem exists_fiber_subset (R : Radii) (c : ℕ → P) (hc : Injective c) (s : ℕ → ℕ → ℝ)
    (hs : Rows s) (hD : Dense (range c)ᶜ) {U : Set (graph R c s 1)} (hUo : IsOpen U)
    (hUne : U.Nonempty) : ∃ x : P, ∀ y : graph R c s 1, y.val.1 = x → y ∈ U := by
  classical
  have hpt : ∀ x, point R c s x ∈ (graph R c s 1) := fun x ↦ point_mem hs.tame.height x
  set D : Set P := range c with hDdef
  have hcD : ∀ i, c i ∈ D := mem_range_self
  have hfib : ∀ y ∈ U, y.val.1 ∉ D → ∃ x : P, ∀ z : (graph R c s 1), z.val.1 = x → z ∈ U := by
    refine fun y hy hyD ↦ ⟨y.val.1, fun z hzy ↦ ?_⟩
    have : z = y := Subtype.ext (eq_of_not_center z.property y.property hzy
      fun i h ↦ hyD (by rw [← hzy, h]; exact hcD i))
    exact this ▸ hy
  obtain ⟨y, hyU⟩ := hUne
  by_cases hyD : y.val.1 ∈ D
  swap
  · exact hfib y hyU hyD
  obtain ⟨i, hi⟩ : ∃ i, y.val.1 = c i := by
    obtain ⟨i, hi⟩ := hyD
    exact ⟨i, hi.symm⟩
  set h := y.val.2 i with hh
  have hh01 : h ∈ Icc (0 : ℝ) 1 := (y.property i).2 hi
  have hex : ∀ n : ℕ, ∃ x, x ∉ D ∧ dist x (c i) < 1 / (n + 1 : ℝ) ∧ x ≠ c i ∧
      |R.u (fun k ↦ s k i) (dist x (c i)) - h| < 1 / (n + 1 : ℝ) := by
    intro n
    have hpos : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
    obtain ⟨x', hx'⟩ := exists_ne (c i)
    obtain ⟨t, ht0, htδ, htu⟩ := R.exists_u_eq (s := fun k ↦ s k i) hh01
      (hs.recur i).1 (hs.recur i).2 (lt_min (dist_pos.mpr hx') hpos)
    have hmem : t ∈ Icc (dist (c i) (c i)) (dist x' (c i)) := by
      rw [dist_self]
      exact ⟨ht0.le, (htδ.trans_le (min_le_left _ _)).le⟩
    obtain ⟨x₁, -, hx₁⟩ := isPreconnected_univ.intermediate_value (mem_univ (c i))
      (mem_univ x') (continuous_id.dist continuous_const).continuousOn hmem
    change dist x₁ (c i) = t at hx₁
    set W : Set P := {x | dist x (c i) < 1 / (n + 1 : ℝ) ∧ 0 < dist x (c i)} ∩
      (fun x ↦ R.u (fun k ↦ s k i) (dist x (c i))) ⁻¹'
        Metric.ball h (1 / (n + 1 : ℝ)) with hW
    have hWo : IsOpen W := by
      refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
      have hdc : Continuous fun x : P ↦ dist x (c i) := continuous_id.dist continuous_const
      refine inter_mem ((isOpen_lt hdc continuous_const).inter
        (isOpen_lt continuous_const hdc) |>.mem_nhds hx.1) ?_
      exact (ContinuousAt.comp (g := R.u fun k ↦ s k i) (f := fun x ↦ dist x (c i))
        (R.continuousAt_u _ hx.1.2) hdc.continuousAt).preimage_mem_nhds
          (Metric.isOpen_ball.mem_nhds hx.2)
    have hWne : W.Nonempty := by
      refine ⟨x₁, ⟨hx₁ ▸ htδ.trans_le (min_le_right _ _), hx₁ ▸ ht0⟩, ?_⟩
      change R.u (fun k ↦ s k i) (dist x₁ (c i)) ∈ Metric.ball h _
      rw [hx₁, htu]
      exact Metric.mem_ball_self hpos
    obtain ⟨x, hxW, hxD⟩ := hD.inter_open_nonempty W hWo hWne
    exact ⟨x, hxD, hxW.1.1, dist_pos.mp hxW.1.2, hxW.2⟩
  choose x hxD hxd hxne hxu using hex
  set z : ℕ → (graph R c s 1) := fun n ↦ ⟨_, hpt (x n)⟩ with hz
  have hxt : Tendsto x atTop (𝓝 (c i)) :=
    tendsto_iff_dist_tendsto_zero.mpr (squeeze_zero (fun _ ↦ dist_nonneg)
      (fun n ↦ (hxd n).le) tendsto_one_div_add_atTop_nhds_zero_nat)
  have hzt : Tendsto z atTop (𝓝 y) := by
    rw [tendsto_subtype_rng]
    have hxt' : Tendsto x atTop (𝓝 y.val.1) := hi ▸ hxt
    refine hxt'.prodMk_nhds (tendsto_pi_nhds.mpr fun j ↦ ?_)
    have hval : ∀ n, (z n).val.2 j = R.u (fun k ↦ s k j) (dist (x n) (c j)) := fun n ↦
      ite_eq_right fun (h : x n = c j) ↦ hxD n (h ▸ hcD j)
    refine Tendsto.congr (fun n ↦ (hval n).symm) ?_
    by_cases hj : j = i
    · subst hj
      have h0 : Tendsto (fun n ↦ R.u (fun k ↦ s k j) (dist (x n) (c j)) - h) atTop (𝓝 0) :=
        squeeze_zero_norm (fun n ↦ (hxu n).le) tendsto_one_div_add_atTop_nhds_zero_nat
      exact tendsto_sub_nhds_zero_iff.mp h0
    · have hne' : y.val.1 ≠ c j := fun he ↦ hj (hc (by rw [← he, hi]))
      rw [(y.property j).1 hne']
      exact (R.continuousAt_u (fun k ↦ s k j) (dist_pos.mpr hne')).tendsto.comp
        (hxt'.dist (tendsto_const_nhds (x := c j)))
  obtain ⟨n, hn⟩ := (hzt.eventually (hUo.mem_nhds hyU)).exists
  exact hfib (z n) hn (hxD n)

/-- The orbit homeomorphisms respect the oscillations asymptotically. -/
private theorem asymptotic (R : Radii) (E : ℕ → P ≃ₜ P)
    (hR : ∀ n, ∀ i ≤ n, ∀ x y : P, dist x y ≤ R.r (n + 1) → dist (E i x) (E i y) < R.r n)
    (c : ℕ → P) (s : ℕ → ℕ → ℝ) (hs : Rows s) (n n' : ℕ) (hn'n : ∀ x, E n' (E n x) = x)
    (i j : ℕ) (hji : c j = E n (c i)) (η : ℝ) (hη : 0 < η) :
    ∀ᶠ x in 𝓝 (c i), x ≠ c i →
      |R.u (fun k ↦ s k j) (dist (E n x) (c j)) - R.u (fun k ↦ s k i) (dist x (c i))| < η := by
  obtain ⟨q, hq⟩ := exists_nat_one_div_lt (show 0 < η / 10 by positivity)
  obtain ⟨M, hfine⟩ := hs.fine q
  set N := M + n + n' + 1 with hNdef
  filter_upwards [Metric.ball_mem_nhds (c i) (R.pos (N + 2))] with x hx hne
  have hd : 0 < dist x (c i) := dist_pos.mpr hne
  have hlt : dist x (c i) < R.r (N + 2) := hx
  obtain ⟨t, ht1, ht2⟩ := R.exists_band hd (hlt.le.trans (R.le_one _))
  have htN : N + 2 ≤ t := by
    by_contra h
    have := R.anti (show t + 1 ≤ N + 2 by omega)
    exact absurd (hlt.trans_le this) (not_lt.mpr ht1)
  obtain ⟨u, rfl⟩ : ∃ u, t = u + 1 := ⟨t - 1, by omega⟩
  have hup : dist (E n x) (c j) < R.r u := by
    rw [hji]
    exact hR u n (by omega) x (c i) ht2
  have hlow : R.r (u + 3) ≤ dist (E n x) (c j) := by
    by_contra h
    have := hR (u + 2) n' (by omega) (E n x) (c j) (not_le.mp h).le
    rw [hji, hn'n, hn'n] at this
    exact absurd this (not_lt.mpr ht1)
  have hMu : M ≤ u := by omega
  have hstep : ∀ col k, u ≤ k → k ≤ u + 2 → |s (k + 1) col - s k col| ≤ 1 / (q + 1 : ℝ) :=
    fun col k hk _ ↦ (hfine k (hMu.trans hk)).2 col
  have h1 := R.u_near (fun k ↦ s k j) hlow hup.le (hstep j)
  have h2 := R.u_near (fun k ↦ s k i) (t := dist x (c i)) (n := u)
    ((R.anti (show u + 2 ≤ u + 3 by omega)).trans ht1)
    (ht2.trans (R.anti (Nat.le_succ u))) (hstep i)
  have h3 := (hfine (u + 1) (hMu.trans (Nat.le_succ u))).1 j i
  rw [abs_le] at h1 h2 h3
  rw [abs_lt]
  constructor <;> linarith [h1.1, h1.2, h2.1, h2.2, h3.1, h3.2]

/-- The limit graph is invertible. -/
private theorem invertible_graph (R : Radii) (E : ℕ → P ≃ₜ P)
    (hinv : ∀ i, ∃ j, E j = (E i)⁻¹)
    (hcomp : ∀ V : Set P, IsOpen V → V.Nonempty → ∃ i, ∀ x, x ∉ V → E i x ∈ V)
    (hR : ∀ n, ∀ i ≤ n, ∀ x y : P, dist x y ≤ R.r (n + 1) → dist (E i x) (E i y) < R.r n)
    (c : ℕ → P) (hc : Injective c) (horb : ∀ n i, ∃ j, c j = E n (c i))
    (hD : Dense (range c)ᶜ) (s : ℕ → ℕ → ℝ) (hs : Rows s)
    [CompactSpace (graph R c s 1)]
    (U : Set (graph R c s 1)) (hUo : IsOpen U) (hUne : U.Nonempty) :
    ∃ h : graph R c s 1 ≃ₜ graph R c s 1, h '' Uᶜ ⊆ U := by
  have hF : ∀ n n', (∀ x, E n' (E n x) = x) → (∀ x, E n (E n' x) = x) →
      ∃ F : C(graph R c s 1, graph R c s 1), (∀ y : graph R c s 1, (F y).val.1 = E n y.val.1) ∧
        ∀ y : graph R c s 1, ∀ j i, c j = E n (c i) → y.val.1 = c i →
          (F y).val.2 j = y.val.2 i :=
    fun n n' h1 h2 ↦ exists_lift R c hc s (E n) (E n') h1 h2 (horb n')
      (asymptotic R E hR c s hs n n' h1)
  have hcancel : ∀ n n', (∀ x, E n' (E n x) = x) →
      ∀ F G : C(graph R c s 1, graph R c s 1),
      (∀ y : graph R c s 1, (F y).val.1 = E n y.val.1) →
      (∀ y : graph R c s 1, ∀ j i, c j = E n (c i) → y.val.1 = c i → (F y).val.2 j = y.val.2 i) →
      (∀ y : (graph R c s 1), (G y).val.1 = E n' y.val.1) →
      (∀ y : (graph R c s 1), ∀ j i, c j = E n' (c i) → y.val.1 = c i → (G y).val.2 j = y.val.2 i) →
      ∀ y, G (F y) = y := by
    intro n n' h1 F G hF1 hF2 hG1 hG2 y
    have hbase : (G (F y)).val.1 = y.val.1 := by rw [hG1, hF1, h1]
    refine Subtype.ext (Prod.ext hbase (funext fun i ↦ ?_))
    by_cases hy : y.val.1 = c i
    · obtain ⟨j, hj⟩ := horb n i
      have hFy : (F y).val.1 = c j := by rw [hF1, hy, hj]
      have hij : c i = E n' (c j) := by rw [hj, h1]
      rw [hG2 (F y) i j hij hFy, hF2 y j i hj hy]
    · rw [((G (F y)).property i).1 (hbase ▸ hy), (y.property i).1 hy, hbase]
  -- the base of the complement
  set π₀ : (graph R c s 1) → P := fun y ↦ y.val.1 with hπ₀
  have hπ₀c : Continuous π₀ := continuous_fst.comp continuous_subtypeVal
  set V : Set P := (π₀ '' Uᶜ)ᶜ with hV
  have hVo : IsOpen V := (hUo.isClosed_compl.isCompact.image hπ₀c).isClosed.isOpen_compl
  have hVne : V.Nonempty := by
    obtain ⟨x, hx⟩ := exists_fiber_subset R c hc s hs hD hUo hUne
    refine ⟨x, ?_⟩
    rintro ⟨z, hz, hzx⟩
    exact hz (hx z hzx)
  obtain ⟨n, hn⟩ := hcomp V hVo hVne
  obtain ⟨n', hn'⟩ := hinv n
  have h1 : ∀ x, E n' (E n x) = x := fun x ↦ by
    rw [hn']; exact (E n).symm_apply_apply x
  have h2 : ∀ x, E n (E n' x) = x := fun x ↦ by
    rw [hn']; exact (E n).apply_symm_apply x
  obtain ⟨F, hF1, hF2⟩ := hF n n' h1 h2
  obtain ⟨G, hG1, hG2⟩ := hF n' n h2 h1
  let H : (graph R c s 1) ≃ₜ (graph R c s 1) :=
    { toFun := F
      invFun := G
      left_inv := hcancel n n' h1 F G hF1 hF2 hG1 hG2
      right_inv := hcancel n' n h2 G F hG1 hG2 hF1 hF2
      continuous_toFun := F.continuous
      continuous_invFun := G.continuous }
  refine ⟨H, ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  by_contra hcon
  have hbase : E n y.val.1 ∈ V := hn _ fun h ↦ h ⟨y, hy, rfl⟩
  exact hbase ⟨H y, hcon, hF1 y⟩

/-- The arc over the first centre contains subcontinua which are not nested. -/
private theorem not_nested_graph (R : Radii) (c : ℕ → P) (hc : Injective c)
    (s : ℕ → ℕ → ℝ) : ¬HasNestedSubcontinua (graph R c s 1) := by
  classical
  intro hnest
  set arc : ℝ → P × (ℕ → ℝ) := fun t ↦ (c 0, update (point R c s (c 0)).2 0 t) with harc
  have harcm : ∀ t ∈ Icc (0 : ℝ) 1, arc t ∈ (graph R c s 1) := by
    intro t ht j
    constructor
    · intro hne
      have hj : j ≠ 0 := fun h ↦ hne (by rw [h])
      change update (_ : ℕ → ℝ) 0 t j = _
      rw [update_of_ne hj]
      exact ite_eq_right hne
    · intro he
      have hj : j = 0 := (hc he).symm
      change update (_ : ℕ → ℝ) 0 t j ∈ _
      rw [hj, update_self]
      exact ht
  have harcc : Continuous arc :=
    continuous_const.prodMk (continuous_const.update 0 continuous_id)
  have harcv : ∀ t, (arc t).2 0 = t := fun t ↦
    update_self (β := fun _ : ℕ ↦ ℝ) 0 t (point R c s (c 0)).2
  have hseg : ∀ lo hi : ℝ, 0 ≤ lo → hi ≤ 1 →
      IsCompact (Subtype.val ⁻¹' (arc '' Icc lo hi) : Set (graph R c s 1)) ∧
        IsPreconnected (Subtype.val ⁻¹' (arc '' Icc lo hi) : Set (graph R c s 1)) := by
    intro lo hi hlo hhi
    have hsubX : arc '' Icc lo hi ⊆ (graph R c s 1) := by
      rintro _ ⟨t, ht, rfl⟩
      exact harcm t ⟨hlo.trans ht.1, ht.2.trans hhi⟩
    have himg : Subtype.val '' (Subtype.val ⁻¹' (arc '' Icc lo hi) : Set (graph R c s 1)) =
        arc '' Icc lo hi := by
      rw [Subtype.image_preimage_coe]
      exact inter_eq_right.mpr hsubX
    constructor
    · rw [Topology.IsEmbedding.subtypeVal.isCompact_iff, himg]
      exact isCompact_Icc.image harcc
    · rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, himg]
      exact isPreconnected_Icc.image _ harcc.continuousOn
  have hA := hseg 0 (2 / 3) le_rfl (by norm_num)
  have hB := hseg (1 / 3) 1 (by norm_num) le_rfl
  have hmeet : (⟨arc (1 / 2), harcm _ (by constructor <;> norm_num)⟩ : (graph R c s 1)) ∈
      (Subtype.val ⁻¹' (arc '' Icc 0 (2 / 3)) : Set (graph R c s 1)) ∩
        Subtype.val ⁻¹' (arc '' Icc (1 / 3) 1) :=
    ⟨⟨1 / 2, by constructor <;> norm_num, rfl⟩, 1 / 2, by constructor <;> norm_num, rfl⟩
  rcases hnest _ _ hA.1 hA.2 hB.1 hB.2 ⟨_, hmeet⟩ with h | h
  · have h0 : (⟨arc 0, harcm _ (by constructor <;> norm_num)⟩ : (graph R c s 1)) ∈
        (Subtype.val ⁻¹' (arc '' Icc 0 (2 / 3)) : Set (graph R c s 1)) :=
      ⟨0, by constructor <;> norm_num, rfl⟩
    obtain ⟨t, ht, he⟩ := h h0
    have := congrArg (fun z : P × (ℕ → ℝ) ↦ z.2 0) he
    simp only [harcv] at this
    linarith [ht.1]
  · have h1 : (⟨arc 1, harcm _ (by constructor <;> norm_num)⟩ : (graph R c s 1)) ∈
        (Subtype.val ⁻¹' (arc '' Icc (1 / 3) 1) : Set (graph R c s 1)) :=
      ⟨1, by constructor <;> norm_num, rfl⟩
    obtain ⟨t, ht, he⟩ := h h1
    have := congrArg (fun z : P × (ℕ → ℝ) ↦ z.2 0) he
    simp only [harcv] at this
    linarith [ht.2]

public theorem disproved :
    ¬ TopologyByExample.OpenProblems.Opit2Ch18To37.NadlerInvertibleChainableIsPseudoArc := by
  intro hN
  obtain ⟨E, hinv, hmul, hcomp⟩ := exists_group
  obtain ⟨R, hR⟩ := exists_radii E
  obtain ⟨c, hc, horb, hD⟩ := exists_orbit E hinv hmul hcomp
  obtain ⟨s, hs, hforce⟩ := exists_rows R c hc
  have : CompactSpace (graph R c s 1) :=
    isCompact_iff_compactSpace.mp (isCompact_graph hs.tame)
  have : ConnectedSpace (graph R c s 1) := connectedSpace_graph hc hs.tame
  let _ := TopologicalSpace.metrizableSpaceMetric (graph R c s 1)
  have : Nontrivial (graph R c s 1) := by
    obtain ⟨x, y, hxy⟩ := exists_pair_ne P
    exact ⟨⟨_, point_mem hs.tame.height x⟩, ⟨_, point_mem hs.tame.height y⟩,
      fun h ↦ hxy (congrArg (fun z : graph R c s 1 ↦ z.val.1) h)⟩
  obtain ⟨e⟩ := hN (graph R c s 1) (isChainable_of_snake (snake_limit R c s hforce Subtype.val
    continuous_subtypeVal Subtype.val_injective fun x ↦ x.property))
    (invertible_graph R E hinv hcomp hR c hc horb hD s hs)
  exact not_nested_graph R c hc s
    (PseudoArcConstruction.hasNestedSubcontinua.of_injective e.continuous e.injective)

end TopologyByExample.OpenProblems.Resolved.TbeOp0709
