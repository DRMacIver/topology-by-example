/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5SeparatorPacking
public import TopologyByExample.Theorems.ConnectedCuts.Conj5ClosedCoreObstruction
public import TopologyByExample.Theorems.ConnectedCuts.Conj5IntersectionDispersion
public import Mathlib.SetTheory.Ordinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.Topology.UrysohnsLemma

/-!
# Structural obstructions for the common-point (apex) case of `TBE-OP-0169`

We study a nontrivial Polish biconnected space `X` without a dispersion point in
which a single point `p : X` belongs to every countable closed separator of `X`
(`IsApexPoint X p`). Writing `Y := ({p}ᶜ : Set X)`, we establish:

1. **Co-countable connectedness equivalence
   (`isApexPoint_iff_forall_countable_isPreconnected_compl`):**
   `IsApexPoint X p` holds iff `Cᶜ` is connected for every countable `C ⊆ Y`; in
   particular, every countable dispersion set of `X` must contain `p`
   (`mem_of_countable_dispersion_of_isApexPoint`).
2. **Universal dispersion of countable separators in `Y` (`apex_clopen_structure`):**
   For every countable `C ⊆ Y` disconnecting `Y` and every nonempty proper clopen
   `H` of `Y \ C`, `Y \ C` is totally disconnected, `insert p H` is connected
   (hence `p ∈ closure H`), and `closure H \ {p}` is totally disconnected. Note
   that total disconnectedness here is strictly weaker than total separation /
   zero-dimensionality and is preserved as stated throughout.
3. **Nowhere countable-boundary opens away from `p` and nowhere rim-countability:**
   As a necessary condition on any apex candidate, every nonempty open `U ⊆ X`
   with `p ∉ closure U` has uncountable frontier
   (`not_countable_frontier_of_not_mem_closure_of_isApexPoint`), so every nonempty
   open subset of `Y` fails `IsRimCountable` (`not_isRimCountable_isOpen_compl_apex`),
   ruling out rim-countable candidates from realizing the apex property.
4. **Automatic closed countable core in `X` and two-piece closed TD cover of `Y`:**
   `exists_closed_countable_core_and_two_td_cover_of_isApexPoint` produces a closed
   countable dispersion set `S ⊆ Y` covering `Y` by two closed totally disconnected
   sets meeting in `S` and making `insert p S` a closed countable dispersion set of `X`
   (`hasClosedCountableCore_univ_of_isApexPoint`, ruling out the no-closed-core regime).
5. **Universal non-transversal and `ω₁` disjoint closed cores in `Y`:**
   Using `Conj5IntersectionDispersion.not_robust_pair`, every nondegenerate connected
   Polish subspace `W ⊆ Y` admits no countable transversal for its countable closed
   separators (`not_exists_countable_transversal_of_polish_subspace_compl_apex`).
   For each such `W` this yields countable closed separators avoiding any countable
   set; when `W = Y`, `apex_clopen_structure` upgrades every countable separator to a
   dispersion set, yielding a family of `ω₁` pairwise disjoint closed countable
   dispersion sets in `Y` (`exists_omega_one_disjoint_closed_cores_compl_apex`).
6. **Infinite disjoint-closure open cells and dispersion boundaries in `Y`:**
   Splitting one open side of a separator gives pairwise disjoint nonempty open
   cells `O n ⊆ Y` with `insert p (O n)` connected, `closure (O n) \ {p}` totally
   disconnected, `closure (O m) ∩ closure (O n) = {p}` for `m ≠ n`, and pairwise
   disjoint closed countable dispersion boundaries `frontier (O n) \ {p}`
   (`exists_infinite_disjoint_closed_cells_and_cores_of_isApexPoint`). These boundaries
   can be chosen locally finite in `Y` and avoiding any prescribed countable subset of
   `Y` (`exists_locallyFinite_cells_avoiding`). Moreover every countable separator of
   `Y` contains such a sequence of dispersion sets (`exists_locallyFinite_cells_inside`).
   Thus removing a compact subset of `Y` from any countable dispersion set of `Y`
   leaves a dispersion set (`dispersion_sdiff_compact`).
7. **Hereditary clopen-trace dispersion
   (`exists_countable_dispersion_subset_inter_clopen_of_isApexPoint`):**
   Using `exists_countable_dispersion_subset_inter_of_polish_biconnected`, for every
   nondegenerate connected Polish `W ⊆ Y`, every countable `C ⊆ Y`, and every nonempty
   proper clopen `H` of `Y \ C`, `W ∩ H` contains a countable dispersion set of `W`.
8. **Zero-puncture Urysohn dispersion-fiber map
   (`exists_urysohn_dispersion_fibers_compl_apex`):**
   There exists a continuous map `g : Y → ℝ` into `[0, 1]` mapping every nondegenerate
   connected subset of `Y` onto `[0, 1]`, with every closed half-band `{g ≤ t}` and
   `{t ≤ g}` (`t ∈ Ioo 0 1`) totally disconnected and every interior fiber `g ⁻¹' {t}`
   a closed totally disconnected dispersion set of `Y`.

This file was written by Gemini (Google's AI model) via Antigravity and Codex (OpenAI's
AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter
open TopologyByExample.Conj5Restoration
open TopologyByExample.Conj5ClosedCoreObstruction
open TopologyByExample.Conj5IntersectionDispersion

namespace TopologyByExample.Conj5ApexObstruction

universe u

variable {X : Type u} [TopologicalSpace X]

/-- `p` is an apex (common point) of `X` if `p` belongs to every countable closed
separator of `X`. -/
def IsApexPoint (X : Type u) [TopologicalSpace X] (p : X) : Prop :=
  ∀ S : Set X, ClosedSeparator S → S.Countable → p ∈ S

private theorem exists_closedSeparator_subset [CompletelyNormalSpace X]
    {D : Set X} (hn : ¬IsPreconnected Dᶜ) :
    ∃ R : Set X, R ⊆ D ∧ ClosedSeparator R := by
  by_contra! h
  apply hn
  apply isPreconnected_of_forall_closedSeparator_inter_nonempty
  intro R hR
  by_contra he
  exact h R (fun x hx ↦ by_contra fun hm ↦ he ⟨x, hm, hx⟩) hR

/-- Helper: extract a nonempty proper clopen subset from a disconnected space. -/
private theorem exists_clopen_nonempty_compl_of_not_isPreconnected_univ
    {Z : Type*} [TopologicalSpace Z] (hnot : ¬IsPreconnected (Set.univ : Set Z)) :
    ∃ U : Set Z, IsClopen U ∧ U.Nonempty ∧ Uᶜ.Nonempty := by
  rw [IsPreconnected] at hnot
  push Not at hnot
  obtain ⟨U, V, hUo, hVo, hcov, ⟨u, _, huU⟩, ⟨v, _, hvV⟩, hEmpty⟩ := hnot
  have hUV : Disjoint U V := by
    rw [disjoint_left]
    intro z hzU hzV
    exact Set.notMem_empty z (hEmpty ▸ ⟨mem_univ z, hzU, hzV⟩)
  have hUcompl : Uᶜ = V := by
    ext z
    constructor
    · intro hzU; exact (hcov (mem_univ z)).resolve_left hzU
    · intro hzV hzU; exact Set.disjoint_left.mp hUV hzU hzV
  exact ⟨U, ⟨by rw [← isOpen_compl_iff, hUcompl]; exact hVo, hUo⟩,
    ⟨u, huU⟩, ⟨v, hUcompl.symm ▸ hvV⟩⟩

/-- **Equivalence with Co-Countable Connectedness Off `p`:**
in a completely normal space `X`, `p` lies in every countable closed separator
of `X` iff `Cᶜ` is preconnected for every countable `C ⊆ X` with `p ∉ C`. -/
theorem isApexPoint_iff_forall_countable_isPreconnected_compl
    [CompletelyNormalSpace X] (p : X) :
    IsApexPoint X p ↔ ∀ C : Set X, C.Countable → p ∉ C → IsPreconnected Cᶜ := by
  constructor
  · intro hap C hCc hpC
    by_contra hnot
    obtain ⟨S, hSC, hSsep⟩ := exists_closedSeparator_subset hnot
    exact hpC (hSC (hap S hSsep (hCc.mono hSC)))
  · intro hconn S hSsep hSc
    by_contra hpS
    have hpre := hconn S hSc hpS
    obtain ⟨_, U, V, hUo, hVo, hUV, ⟨u, hu⟩, ⟨v, hv⟩, hcov⟩ := hSsep
    rcases hpre.subset_or_subset hUo hVo hUV hcov.ge with hU | hV
    · exact Set.disjoint_left.mp hUV (hU (hcov ▸ Or.inr hv)) hv
    · exact Set.disjoint_left.mp hUV hu (hV (hcov ▸ Or.inl hu))

/-- Every countable dispersion set of an apex space must contain `p`. -/
theorem mem_of_countable_dispersion_of_isApexPoint
    [PolishSpace X] [PreconnectedSpace X] [Nontrivial X]
    {p : X} (hap : IsApexPoint X p) {D : Set X} (hDc : D.Countable)
    (hTd : IsTotallyDisconnected Dᶜ) : p ∈ D := by
  by_contra hpD
  have hconn := (isApexPoint_iff_forall_countable_isPreconnected_compl p).mp hap D hDc hpD
  have hunc : ¬Dᶜ.Countable := fun hc ↦
    not_countable_of_isOpen_nonempty isOpen_univ univ_nonempty
      ((hDc.union hc).mono fun x _ ↦ by
        by_cases hx : x ∈ D
        · exact Or.inl hx
        · exact Or.inr hx)
  have hnt : Dᶜ.Nontrivial := by
    by_contra hs
    exact hunc (Set.not_nontrivial_iff.mp hs).countable
  obtain ⟨a, ha, b, hb, hab⟩ := hnt
  exact hab (hTd Dᶜ Subset.rfl hconn ha hb)

/-- Helper: in a connected `T₁` space `Z`, if `H` is clopen in `Z \ {p}`, then
`insert p H` is preconnected. -/
private theorem isPreconnected_insert_of_clopen_compl_singleton
    {Z : Type*} [TopologicalSpace Z] [T1Space Z] [PreconnectedSpace Z]
    (p : Z) {H : Set (({p}ᶜ : Set Z))} (hHcl : IsClopen H) :
    IsPreconnected (insert p (Subtype.val '' H)) := by
  have hmain : ∀ U V : Set Z, IsOpen U → IsOpen V →
      insert p (Subtype.val '' H) ⊆ U ∪ V → p ∈ U →
      (insert p (Subtype.val '' H) ∩ V).Nonempty →
      (insert p (Subtype.val '' H) ∩ (U ∩ V)).Nonempty := by
    intro U V hUo hVo hcov hpU ⟨b, hbS, hbV⟩
    by_contra hEmpty
    have hUVdisj : ∀ z ∈ insert p (Subtype.val '' H), ¬(z ∈ U ∧ z ∈ V) := fun z hz ⟨hU, hV⟩ ↦
      hEmpty ⟨z, hz, hU, hV⟩
    have hbp : b ≠ p := fun hEq ↦ hUVdisj p (mem_insert p _) ⟨hpU, hEq ▸ hbV⟩
    let A : Set Z := Subtype.val '' H ∩ V
    have hAne : A.Nonempty := ⟨b, (mem_insert_iff.mp hbS).resolve_left hbp, hbV⟩
    have hAp : p ∉ A := fun ⟨⟨w, _, hwEq⟩, _⟩ ↦ w.property hwEq
    have hAo : IsOpen A :=
      (isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal H hHcl.isOpen).inter hVo
    have hScl : IsClosed (insert p (Subtype.val '' H)) := by
      have hEq : insert p (Subtype.val '' H) = (Subtype.val '' Hᶜ)ᶜ := by
        ext z
        constructor
        · rintro (rfl | ⟨w, hwH, rfl⟩) ⟨u, huHc, huEq⟩
          · exact u.property huEq
          · exact huHc ((Subtype.ext huEq) ▸ hwH)
        · intro hnot
          by_cases hzp : z = p
          · exact Or.inl hzp
          · right
            refine ⟨⟨z, hzp⟩, ?_, rfl⟩
            by_contra hHc
            exact hnot ⟨⟨z, hzp⟩, hHc, rfl⟩
      rw [hEq]
      exact (isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal
        Hᶜ hHcl.compl.isOpen).isClosed_compl
    have hAcl : IsClosed A := by
      have hEq : A = insert p (Subtype.val '' H) \ U := by
        ext z
        constructor
        · rintro ⟨hzH, hzV⟩
          exact ⟨Or.inr hzH, fun hzU ↦ hUVdisj z (Or.inr hzH) ⟨hzU, hzV⟩⟩
        · rintro ⟨hzS, hznotU⟩
          have hzp : z ≠ p := fun hEq ↦ hznotU (hEq ▸ hpU)
          exact ⟨(mem_insert_iff.mp hzS).resolve_left hzp, (hcov hzS).resolve_left hznotU⟩
      rw [hEq]
      exact hScl.sdiff hUo
    have hAuniv : A ≠ Set.univ := fun hEq ↦ hAp (hEq.symm ▸ mem_univ p)
    exact hAuniv ((isClopen_iff.mp ⟨hAcl, hAo⟩).resolve_left hAne.ne_empty)
  intro U V hUo hVo hcov hUne hVne
  by_cases hpU : p ∈ U
  · exact hmain U V hUo hVo hcov hpU hVne
  · have hpV : p ∈ V := (hcov (mem_insert p _)).resolve_left hpU
    obtain ⟨z, hzS, hzV, hzU⟩ :=
      hmain V U hVo hUo (hcov.trans (by rw [union_comm])) hpV hUne
    exact ⟨z, hzS, hzU, hzV⟩

/-- **Universal Dispersion & Cell-Connectedness Structure in `Y := {p}ᶜ`:**
under `IsApexPoint X p`, for every countable `C ⊆ {p}ᶜ` and every nonempty proper
clopen `H` of `({p} ∪ C)ᶜ`:
1. `insert p (Subtype.val '' H)` is preconnected (and nondegenerate), hence
   `p ∈ closure (Subtype.val '' H)`;
2. `({p} ∪ C)ᶜ` is **totally disconnected** (so `C` disperses `{p}ᶜ`);
3. `closure (Subtype.val '' H) \ {p}` is **totally disconnected**. -/
theorem apex_clopen_structure
    [PolishSpace X] [BiconnectedSpace X]
    {p : X} (hap : IsApexPoint X p) {C : Set X} (hCc : C.Countable) (hpC : p ∉ C)
    {H : Set (({p} ∪ C)ᶜ : Set X)} (hHcl : IsClopen H) (hHne : H.Nonempty) (hHcne : Hᶜ.Nonempty) :
    IsPreconnected (insert p (Subtype.val '' H)) ∧
    p ∈ closure (Subtype.val '' H) ∧
    IsTotallyDisconnected (({p} ∪ C)ᶜ : Set X) ∧
    IsTotallyDisconnected (closure (Subtype.val '' H) \ {p}) := by
  let : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  have hZconn : IsPreconnected Cᶜ :=
    (isApexPoint_iff_forall_countable_isPreconnected_compl p).mp hap C hCc hpC
  have : BiconnectedSpace (Cᶜ : Set X) := biconnectedSpace_of_isPreconnected hZconn
  have : PreconnectedSpace (Cᶜ : Set X) := BiconnectedSpace.toPreconnectedSpace
  let pZ : (Cᶜ : Set X) := ⟨p, hpC⟩
  let e : (({pZ}ᶜ : Set (Cᶜ : Set X))) → (({p} ∪ C)ᶜ : Set X) :=
    fun z ↦ ⟨z.val.val, by
      rintro (hxp | hzC)
      · exact z.property (Subtype.ext hxp)
      · exact z.val.property hzC⟩
  have he_cont : Continuous e :=
    Continuous.subtype_mk (continuous_subtypeVal.comp continuous_subtypeVal) _
  let H_Z : Set (({pZ}ᶜ : Set (Cᶜ : Set X))) := e ⁻¹' H
  have hHZ_cl : IsClopen H_Z := hHcl.preimage he_cont
  have himg_eq : ∀ (K : Set (({p} ∪ C)ᶜ : Set X)),
      Subtype.val '' (insert pZ (Subtype.val '' (e ⁻¹' K)) : Set (Cᶜ : Set X)) =
      insert p (Subtype.val '' K) := by
    intro K
    ext x
    constructor
    · rintro ⟨z, rfl | ⟨w, hw, rfl⟩, rfl⟩
      · exact Or.inl rfl
      · exact Or.inr ⟨e w, hw, rfl⟩
    · rintro (rfl | ⟨w, hwK, rfl⟩)
      · exact ⟨pZ, Or.inl rfl, rfl⟩
      · have hwC : w.val ∉ C := fun h ↦ w.property (Or.inr h)
        have hwp : (⟨w.val, hwC⟩ : (Cᶜ : Set X)) ≠ pZ :=
          fun h ↦ w.property (Or.inl (congrArg Subtype.val h))
        refine ⟨⟨w.val, hwC⟩, Or.inr ⟨⟨⟨w.val, hwC⟩, hwp⟩, ?_, rfl⟩, rfl⟩
        exact show e ⟨⟨w.val, hwC⟩, hwp⟩ ∈ K from hwK
  have hH_conn : IsPreconnected (insert p (Subtype.val '' H)) :=
    himg_eq H ▸ (isPreconnected_insert_of_clopen_compl_singleton pZ hHZ_cl).image
      Subtype.val continuous_subtypeVal.continuousOn
  have hHc_conn : IsPreconnected (insert p (Subtype.val '' Hᶜ)) :=
    himg_eq Hᶜ ▸ (isPreconnected_insert_of_clopen_compl_singleton pZ hHZ_cl.compl).image
      Subtype.val continuous_subtypeVal.continuousOn
  have hp_cl : p ∈ closure (Subtype.val '' H) := by
    by_contra hpnot
    obtain ⟨u, huH⟩ := hHne
    have hcov : insert p (Subtype.val '' H) ⊆
        (closure (Subtype.val '' H))ᶜ ∪ ({p} : Set X)ᶜ := by
      rintro z (rfl | ⟨w, _, rfl⟩)
      · exact Or.inl hpnot
      · exact Or.inr fun hEq ↦ w.property (Or.inl hEq)
    obtain ⟨z, hzS, hzU, hzV⟩ := hH_conn (closure (Subtype.val '' H))ᶜ ({p} : Set X)ᶜ
      isClosed_closure.isOpen_compl isClosed_singleton.isOpen_compl hcov
      ⟨p, mem_insert p _, hpnot⟩
      ⟨u.val, Or.inr ⟨u, huH, rfl⟩, fun hEq ↦ u.property (Or.inl hEq)⟩
    rcases hzS with rfl | hzH
    · exact hzV rfl
    · exact hzU (subset_closure hzH)
  obtain ⟨u, huH⟩ := hHne
  obtain ⟨v, hvHc⟩ := hHcne
  have hHnt : (insert p (Subtype.val '' H)).Nontrivial :=
    ⟨p, mem_insert p _, u.val, Or.inr ⟨u, huH, rfl⟩, fun hEq ↦ u.property (Or.inl hEq.symm)⟩
  have hHcnt : (insert p (Subtype.val '' Hᶜ)).Nontrivial :=
    ⟨p, mem_insert p _, v.val, Or.inr ⟨v, hvHc, rfl⟩, fun hEq ↦ v.property (Or.inl hEq.symm)⟩
  have hclH_disj : Disjoint (closure (Subtype.val '' H) \ {p})
      (insert p (Subtype.val '' Hᶜ)) := by
    rw [disjoint_left]
    rintro z ⟨hzCl, hzp⟩ (rfl | ⟨w, hwHc, rfl⟩)
    · exact hzp rfl
    · obtain ⟨W, hWo, hWP⟩ := isOpen_induced_iff.mp hHcl.compl.isOpen
      have hwW : w.val ∈ W := by change w ∈ Subtype.val ⁻¹' W; rwa [hWP]
      obtain ⟨y, hyW, ⟨a, haH, rfl⟩⟩ := mem_closure_iff.mp hzCl W hWo hwW
      exact (show a ∈ Hᶜ by change a ∈ Subtype.val ⁻¹' W at hyW; rwa [← hWP]) haH
  have hclH_td : IsTotallyDisconnected (closure (Subtype.val '' H) \ {p}) := fun K hKsub hKconn ↦
    (BiconnectedSpace.subsingleton_or_subsingleton hKconn hHc_conn
      (hclH_disj.mono_left hKsub)).resolve_right hHcnt.not_subsingleton
  have hclHc_disj : Disjoint (closure (Subtype.val '' Hᶜ) \ {p})
      (insert p (Subtype.val '' H)) := by
    rw [disjoint_left]
    rintro z ⟨hzCl, hzp⟩ (rfl | ⟨w, hwH, rfl⟩)
    · exact hzp rfl
    · obtain ⟨W, hWo, hWP⟩ := isOpen_induced_iff.mp hHcl.isOpen
      have hwW : w.val ∈ W := by change w ∈ Subtype.val ⁻¹' W; rwa [hWP]
      obtain ⟨y, hyW, ⟨a, haHc, rfl⟩⟩ := mem_closure_iff.mp hzCl W hWo hwW
      exact haHc (show a ∈ H by change a ∈ Subtype.val ⁻¹' W at hyW; rwa [← hWP])
  have hclHc_td : IsTotallyDisconnected (closure (Subtype.val '' Hᶜ) \ {p}) := fun K hKsub hKconn ↦
    (BiconnectedSpace.subsingleton_or_subsingleton hKconn hH_conn
      (hclHc_disj.mono_left hKsub)).resolve_right hHnt.not_subsingleton
  have hcompl_td : IsTotallyDisconnected (({p} ∪ C)ᶜ : Set X) := by
    intro K hKsub hKconn
    obtain ⟨U, hUo, hUP⟩ := isOpen_induced_iff.mp hHcl.isOpen
    obtain ⟨V, hVo, hVP⟩ := isOpen_induced_iff.mp hHcl.compl.isOpen
    have hcov : K ⊆ U ∪ V := by
      intro x hxK
      have hx : x ∈ (({p} ∪ C)ᶜ : Set X) := hKsub hxK
      by_cases hH : (⟨x, hx⟩ : (({p} ∪ C)ᶜ : Set X)) ∈ H
      · left; exact show (⟨x, hx⟩ : (({p} ∪ C)ᶜ : Set X)) ∈ Subtype.val ⁻¹' U by rwa [hUP]
      · right; exact show (⟨x, hx⟩ : (({p} ∪ C)ᶜ : Set X)) ∈ Subtype.val ⁻¹' V by rwa [hVP]
    have hKUV : ¬(K ∩ (U ∩ V)).Nonempty := by
      rintro ⟨x, hxK, hxU, hxV⟩
      have hx : x ∈ (({p} ∪ C)ᶜ : Set X) := hKsub hxK
      have hxH : (⟨x, hx⟩ : (({p} ∪ C)ᶜ : Set X)) ∈ H := hUP ▸ hxU
      have hxHc : (⟨x, hx⟩ : (({p} ∪ C)ᶜ : Set X)) ∈ Hᶜ := hVP ▸ hxV
      exact hxHc hxH
    have hcase : K ⊆ U ∨ K ⊆ V := by
      by_contra hnot
      have h1 : ¬K ⊆ U := fun h ↦ hnot (Or.inl h)
      have h2 : ¬K ⊆ V := fun h ↦ hnot (Or.inr h)
      obtain ⟨a, haK, haU⟩ := Set.not_subset.mp h1
      obtain ⟨b, hbK, hbV⟩ := Set.not_subset.mp h2
      have haV : a ∈ V := (hcov haK).resolve_left haU
      have hbU : b ∈ U := (hcov hbK).resolve_right hbV
      exact hKUV (hKconn U V hUo hVo hcov ⟨b, hbK, hbU⟩ ⟨a, haK, haV⟩)
    rcases hcase with hKU | hKV
    · refine hclH_td K (fun x hxK ↦ ?_) hKconn
      have hx : x ∈ (({p} ∪ C)ᶜ : Set X) := hKsub hxK
      have hxH : (⟨x, hx⟩ : (({p} ∪ C)ᶜ : Set X)) ∈ H := hUP ▸ hKU hxK
      exact ⟨subset_closure ⟨⟨x, hx⟩, hxH, rfl⟩, fun hEq ↦ hx (Or.inl hEq)⟩
    · refine hclHc_td K (fun x hxK ↦ ?_) hKconn
      have hx : x ∈ (({p} ∪ C)ᶜ : Set X) := hKsub hxK
      have hxHc : (⟨x, hx⟩ : (({p} ∪ C)ᶜ : Set X)) ∈ Hᶜ := hVP ▸ hKV hxK
      exact ⟨subset_closure ⟨⟨x, hx⟩, hxHc, rfl⟩, fun hEq ↦ hx (Or.inl hEq)⟩
  exact ⟨hH_conn, hp_cl, hcompl_td, hclH_td⟩

/-- **Nowhere Countable-Boundary Opens Away from `p`:**
every nonempty open set `U ⊆ X` with `p ∉ closure U` has uncountable frontier. -/
theorem not_countable_frontier_of_not_mem_closure_of_isApexPoint
    {p : X} (hap : IsApexPoint X p) {U : Set X} (hUo : IsOpen U) (hUne : U.Nonempty)
    (hpcl : p ∉ closure U) : ¬(frontier U).Countable := by
  intro hfc
  have hpfr : p ∉ frontier U := fun h ↦ hpcl h.1
  have hsep : ClosedSeparator (frontier U) := by
    refine ⟨isClosed_frontier, U, (closure U)ᶜ, hUo, isClosed_closure.isOpen_compl,
      disjoint_left.mpr (fun _ hxU hxC ↦ hxC (subset_closure hxU)),
      hUne, ⟨p, hpcl⟩, ?_⟩
    ext x
    rw [mem_compl_iff, mem_union, mem_compl_iff, frontier, hUo.interior_eq, Set.mem_sdiff]
    constructor
    · rintro (hxU | hxcl) ⟨hcl, hnotU⟩
      · exact hnotU hxU
      · exact hxcl hcl
    · intro h
      by_cases hxU : x ∈ U
      · exact Or.inl hxU
      · exact Or.inr fun hcl ↦ h ⟨hcl, hxU⟩
  exact hpfr (hap (frontier U) hsep hfc)

/-- **Nowhere Rim-Countability Off `p`:**
every nonempty open subset `V ⊆ {p}ᶜ` fails `IsRimCountable`. This is a necessary
condition on any apex candidate, ruling out rim-countable candidates from realizing
the apex property. -/
theorem not_isRimCountable_isOpen_compl_apex
    [RegularSpace X]
    {p : X} (hap : IsApexPoint X p) {V : Set X} (hVo : IsOpen V) (hVne : V.Nonempty)
    (hpV : p ∉ V) : ¬IsRimCountable V := by
  rintro ⟨ℬ, hℬ, hℬc⟩
  obtain ⟨x, hxV⟩ := hVne
  obtain ⟨T, hTnhds, hTcl, hTV⟩ := exists_mem_nhds_isClosed_subset (hVo.mem_nhds hxV)
  obtain ⟨W, hWT, hWo, hxW⟩ := mem_nhds_iff.mp hTnhds
  have hWcl : closure W ⊆ V := (closure_minimal hWT hTcl).trans hTV
  have hWsub_open : IsOpen (Subtype.val ⁻¹' W : Set V) := hWo.preimage continuous_subtypeVal
  obtain ⟨B, hBmem, hxB, hBW⟩ :=
    hℬ.exists_subset_of_mem_open (show (⟨x, hxV⟩ : V) ∈ Subtype.val ⁻¹' W from hxW) hWsub_open
  have hBo : IsOpen B := hℬ.isOpen hBmem
  let U : Set X := Subtype.val '' B
  have hUo : IsOpen U := hVo.isOpenMap_subtypeVal B hBo
  have hUne : U.Nonempty := ⟨x, ⟨⟨x, hxV⟩, hxB, rfl⟩⟩
  have hUsubW : U ⊆ W := by
    rintro _ ⟨y, hyB, rfl⟩
    exact hBW hyB
  have hUclV : closure U ⊆ V := (closure_mono hUsubW).trans hWcl
  have hpcl : p ∉ closure U := fun hp ↦ hpV (hUclV hp)
  have hfr_sub : frontier U ⊆ Subtype.val '' frontier B := by
    intro y ⟨hyCl, hyInt⟩
    have hyV : y ∈ V := hUclV hyCl
    refine ⟨⟨y, hyV⟩, ⟨?_, ?_⟩, rfl⟩
    · rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
      exact hyCl
    · rw [hBo.interior_eq]
      intro hyB
      exact hyInt (hUo.interior_eq.symm ▸ ⟨⟨y, hyV⟩, hyB, rfl⟩)
  exact not_countable_frontier_of_not_mem_closure_of_isApexPoint hap hUo hUne hpcl
    (((hℬc B hBmem).image Subtype.val).mono hfr_sub)

/-- Corollary: `Y := {p}ᶜ` itself is not rim-countable. -/
theorem not_isRimCountable_compl_apex
    [RegularSpace X] [T1Space X] [Nontrivial X]
    {p : X} (hap : IsApexPoint X p) : ¬IsRimCountable (({p}ᶜ : Set X)) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  have hne : (({p}ᶜ : Set X)).Nonempty := by
    by_cases hap' : a = p
    · exact ⟨b, fun h ↦ hab (hap'.trans h.symm)⟩
    · exact ⟨a, hap'⟩
  exact not_isRimCountable_isOpen_compl_apex hap isClosed_singleton.isOpen_compl hne
    (fun h ↦ h rfl)

/-- Helper: given a closed countable separator `S ⊆ {p}ᶜ` of `{p}ᶜ` with clopen separation
`({p} ∪ S)ᶜ = O₁ ∪ O₂`, extract the full two-piece closed TD cover structure. -/
private theorem apex_two_td_cover_of_closed_separator
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    {p : X} (hap : IsApexPoint X p) {S O₁ O₂ : Set X}
    (hSsub : S ⊆ {p}ᶜ) (hSc : S.Countable)
    (hO₁o : IsOpen O₁) (hO₂o : IsOpen O₂)
    (hO₁ne : O₁.Nonempty) (hO₂ne : O₂.Nonempty) (hOdisj : Disjoint O₁ O₂)
    (hOcov : O₁ ∪ O₂ = ({p} ∪ S)ᶜ) :
    IsTotallyDisconnected (({p} ∪ S)ᶜ : Set X) ∧
    IsPreconnected (insert p O₁) ∧ IsPreconnected (insert p O₂) ∧
    p ∈ closure O₁ ∧ p ∈ closure O₂ ∧
    IsTotallyDisconnected (closure O₁ \ {p}) ∧ IsTotallyDisconnected (closure O₂ \ {p}) ∧
    (closure O₁ \ {p}) ∪ (closure O₂ \ {p}) = ({p}ᶜ : Set X) ∧
    (closure O₁ \ {p}) ∩ (closure O₂ \ {p}) ⊆ S := by
  let : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  have hpS : p ∉ S := fun h ↦ hSsub h rfl
  let H : Set (({p} ∪ S)ᶜ : Set X) := Subtype.val ⁻¹' O₁
  have hH_val : Subtype.val '' H = O₁ := by
    ext x
    constructor
    · rintro ⟨z, hz, rfl⟩; exact hz
    · intro hx
      have hxC : x ∈ ({p} ∪ S)ᶜ := by rw [← hOcov]; exact Or.inl hx
      exact ⟨⟨x, hxC⟩, hx, rfl⟩
  have hHc_val : Subtype.val '' Hᶜ = O₂ := by
    ext x
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact (hOcov.symm ▸ z.property : z.val ∈ O₁ ∪ O₂).resolve_left hz
    · intro hx
      have hxC : x ∈ ({p} ∪ S)ᶜ := by rw [← hOcov]; exact Or.inr hx
      exact ⟨⟨x, hxC⟩, fun hx1 ↦ Set.disjoint_left.mp hOdisj hx1 hx, rfl⟩
  have hHcl : IsClopen H := by
    refine ⟨?_, hO₁o.preimage continuous_subtypeVal⟩
    rw [← isOpen_compl_iff]
    have hEq : Hᶜ = Subtype.val ⁻¹' O₂ := by
      ext z
      constructor
      · intro hz; exact (hOcov.symm ▸ z.property : z.val ∈ O₁ ∪ O₂).resolve_left hz
      · intro hz hz1; exact Set.disjoint_left.mp hOdisj hz1 hz
    rw [hEq]
    exact hO₂o.preimage continuous_subtypeVal
  have hHne : H.Nonempty := by
    obtain ⟨a, ha⟩ := hO₁ne
    exact ⟨⟨a, hOcov ▸ Or.inl ha⟩, ha⟩
  have hHcne : Hᶜ.Nonempty := by
    obtain ⟨b, hb⟩ := hO₂ne
    exact ⟨⟨b, hOcov ▸ Or.inr hb⟩, fun hb1 ↦ Set.disjoint_left.mp hOdisj hb1 hb⟩
  have h1 := apex_clopen_structure hap hSc hpS hHcl hHne hHcne
  have h2 := apex_clopen_structure hap hSc hpS hHcl.compl hHcne (by rwa [compl_compl])
  rw [hH_val] at h1
  rw [hHc_val] at h2
  have hcov_cl : (closure O₁ \ {p}) ∪ (closure O₂ \ {p}) = ({p}ᶜ : Set X) := by
    ext x
    constructor
    · rintro (⟨_, hxp⟩ | ⟨_, hxp⟩) <;> exact hxp
    · intro hxp
      have hdense : closure (O₁ ∪ O₂) = Set.univ := by
        rw [hOcov]
        exact (dense_compl_of_countable ((countable_singleton p).union hSc)).closure_eq
      have hxcl : x ∈ closure O₁ ∪ closure O₂ := by
        rw [← closure_union, hdense]; exact mem_univ x
      rcases hxcl with h | h
      · exact Or.inl ⟨h, hxp⟩
      · exact Or.inr ⟨h, hxp⟩
  have hinter : (closure O₁ \ {p}) ∩ (closure O₂ \ {p}) ⊆ S := by
    rintro x ⟨⟨hx1, hxp⟩, ⟨hx2, _⟩⟩
    by_contra hxS
    have hx : x ∈ ({p} ∪ S)ᶜ := by
      rintro (rfl | h)
      · exact hxp rfl
      · exact hxS h
    rcases (hOcov.symm ▸ hx : x ∈ O₁ ∪ O₂) with hxO1 | hxO2
    · obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.mp hx2 O₁ hO₁o hxO1
      exact Set.disjoint_left.mp hOdisj hy1 hy2
    · obtain ⟨y, hy2, hy1⟩ := mem_closure_iff.mp hx1 O₂ hO₂o hxO2
      exact Set.disjoint_left.mp hOdisj hy1 hy2
  exact ⟨h1.2.2.1, h1.1, h2.1, h1.2.1, h2.2.1, h1.2.2.2, h2.2.2.2, hcov_cl, hinter⟩

/-- **Automatic Closed Countable Core in `X` and Two-Piece Closed TD Cover of `Y`:**
every nontrivial Polish biconnected space `X` with `IsApexPoint X p` (even without
excluding a dispersion point; `S` is necessarily nonempty when `¬HasDispersionPoint X`)
admits a closed countable dispersion set `S ⊆ {p}ᶜ` of `{p}ᶜ` such that `insert p S`
is a closed countable dispersion set of `X`, together with disjoint nonempty open
sets `O₁, O₂ ⊆ {p}ᶜ` with `O₁ ∪ O₂ = ({p} ∪ S)ᶜ`, `IsPreconnected (insert p Oᵢ)`,
and totally disconnected `Y`-closures `closure Oᵢ \ {p}` covering `{p}ᶜ` and meeting
in `S`. -/
theorem exists_closed_countable_core_and_two_td_cover_of_isApexPoint
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    {p : X} (hap : IsApexPoint X p) :
    ∃ S O₁ O₂ : Set X,
      S ⊆ {p}ᶜ ∧ IsClosed (Subtype.val ⁻¹' S : Set ({p}ᶜ : Set X)) ∧ S.Countable ∧
      IsClosed (insert p S) ∧ IsTotallyDisconnected (({p} ∪ S)ᶜ : Set X) ∧
      IsOpen O₁ ∧ IsOpen O₂ ∧ O₁.Nonempty ∧ O₂.Nonempty ∧ Disjoint O₁ O₂ ∧
      O₁ ∪ O₂ = ({p} ∪ S)ᶜ ∧
      IsPreconnected (insert p O₁) ∧ IsPreconnected (insert p O₂) ∧
      IsTotallyDisconnected (closure O₁ \ {p}) ∧ IsTotallyDisconnected (closure O₂ \ {p}) ∧
      (closure O₁ \ {p}) ∪ (closure O₂ \ {p}) = ({p}ᶜ : Set X) ∧
      (closure O₁ \ {p}) ∩ (closure O₂ \ {p}) = S := by
  let : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  obtain ⟨D, hDc, hDtd⟩ := exists_countable_dispersion_set_of_polishSpace_biconnected (X := X)
  have hpD : p ∈ D := mem_of_countable_dispersion_of_isApexPoint hap hDc hDtd
  let C : Set X := D \ {p}
  have hCc : C.Countable := hDc.mono sdiff_subset
  have hCD : ({p} ∪ C : Set X) = D := by
    ext x; by_cases hx : x = p <;> simp [C, hx, hpD]
  have hD_unc : ¬Dᶜ.Countable := fun hc ↦
    not_countable_of_isOpen_nonempty isOpen_univ univ_nonempty
      ((hDc.union hc).mono fun x _ ↦ by
        by_cases hx : x ∈ D
        · exact Or.inl hx
        · exact Or.inr hx)
  have hDnt : Dᶜ.Nontrivial := by
    by_contra hs; exact hD_unc (Set.not_nontrivial_iff.mp hs).countable
  have hD_disc : ¬IsPreconnected (Set.univ : Set (({p} ∪ C)ᶜ : Set X)) := by
    intro hpre
    have hpreX : IsPreconnected Dᶜ := by
      have hEq : Subtype.val '' (Set.univ : Set (({p} ∪ C)ᶜ : Set X)) = Dᶜ := by
        rw [image_univ, Subtype.range_coe, hCD]
      exact hEq ▸ hpre.image Subtype.val continuous_subtypeVal.continuousOn
    obtain ⟨a, ha, b, hb, hab⟩ := hDnt
    exact hab (hDtd Dᶜ Subset.rfl hpreX ha hb)
  obtain ⟨U, hUcl, ⟨u, huU⟩, ⟨v, hvUc⟩⟩ :=
    exists_clopen_nonempty_compl_of_not_isPreconnected_univ hD_disc
  let A : Set X := Subtype.val '' U
  let B : Set X := Subtype.val '' Uᶜ
  have hAB : A ∪ B = ({p} ∪ C)ᶜ := by
    rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]
  have hA_disj : Disjoint A (closure B) := by
    rw [disjoint_left]
    rintro _ ⟨a, haU, rfl⟩ haCl
    obtain ⟨W, hWo, hWP⟩ := isOpen_induced_iff.mp hUcl.isOpen
    have haW : a.val ∈ W := by change a ∈ Subtype.val ⁻¹' W; rwa [hWP]
    obtain ⟨z, hzW, ⟨b, hbU, rfl⟩⟩ := mem_closure_iff.mp haCl W hWo haW
    exact hbU (show b ∈ U by change b ∈ Subtype.val ⁻¹' W at hzW; rwa [← hWP])
  have hB_disj : Disjoint B (closure A) := by
    rw [disjoint_left]
    rintro _ ⟨b, hbU, rfl⟩ hbCl
    obtain ⟨W, hWo, hWP⟩ := isOpen_induced_iff.mp hUcl.compl.isOpen
    have hbW : b.val ∈ W := by change b ∈ Subtype.val ⁻¹' W; rwa [hWP]
    obtain ⟨z, hzW, ⟨a, haU, rfl⟩⟩ := mem_closure_iff.mp hbCl W hWo hbW
    exact (show a ∈ Uᶜ by change a ∈ Subtype.val ⁻¹' W at hzW; rwa [← hWP]) haU
  let S : Set X := (closure A ∩ closure B) \ {p}
  let O₁ : Set X := ({p}ᶜ : Set X) \ closure B
  let O₂ : Set X := ({p}ᶜ : Set X) \ closure A
  have hSsub_C : S ⊆ C := by
    rintro x ⟨⟨hxA, hxB⟩, hxp⟩
    by_contra hxC
    have hx : x ∈ ({p} ∪ C)ᶜ := by
      rintro (rfl | h)
      · exact hxp rfl
      · exact hxC h
    rcases (hAB.symm ▸ hx : x ∈ A ∪ B) with hxA' | hxB'
    · exact Set.disjoint_left.mp hA_disj hxA' hxB
    · exact Set.disjoint_left.mp hB_disj hxB' hxA
  have hSsub : S ⊆ {p}ᶜ := fun _ h ↦ h.2
  have hSc : S.Countable := hCc.mono hSsub_C
  have hScl_Y : IsClosed (Subtype.val ⁻¹' S : Set ({p}ᶜ : Set X)) := by
    have hEq : (Subtype.val ⁻¹' S : Set ({p}ᶜ : Set X)) =
        Subtype.val ⁻¹' (closure A ∩ closure B) := by
      ext z; simp [S]
    rw [hEq]
    exact (isClosed_closure.inter isClosed_closure).preimage continuous_subtypeVal
  have hScl_X : IsClosed (insert p S) := by
    have hEq : insert p S = insert p (closure A ∩ closure B) := by
      ext x; by_cases hx : x = p <;> simp [S, hx]
    rw [hEq]
    exact isClosed_singleton.union (isClosed_closure.inter isClosed_closure)
  have hcl_univ : closure A ∪ closure B = Set.univ := by
    rw [← closure_union, hAB, hCD, (dense_compl_of_countable hDc).closure_eq]
  have hO₁o : IsOpen O₁ := isClosed_singleton.isOpen_compl.sdiff isClosed_closure
  have hO₂o : IsOpen O₂ := isClosed_singleton.isOpen_compl.sdiff isClosed_closure
  have hAO₁ : A ⊆ O₁ := fun x hxA ↦ by
    rcases hxA with ⟨a, haU, rfl⟩
    exact ⟨fun h ↦ a.property (Or.inl h), Set.disjoint_left.mp hA_disj ⟨a, haU, rfl⟩⟩
  have hBO₂ : B ⊆ O₂ := fun x hxB ↦ by
    rcases hxB with ⟨b, hbU, rfl⟩
    exact ⟨fun h ↦ b.property (Or.inl h), Set.disjoint_left.mp hB_disj ⟨b, hbU, rfl⟩⟩
  have hO₁ne : O₁.Nonempty := ⟨u.val, hAO₁ ⟨u, huU, rfl⟩⟩
  have hO₂ne : O₂.Nonempty := ⟨v.val, hBO₂ ⟨v, hvUc, rfl⟩⟩
  have hOdisj : Disjoint O₁ O₂ := by
    rw [disjoint_left]
    rintro x ⟨_, hxB⟩ ⟨_, hxA⟩
    exact (hcl_univ ▸ mem_univ x : x ∈ closure A ∪ closure B).elim hxA hxB
  have hOcov : O₁ ∪ O₂ = ({p} ∪ S)ᶜ := by
    ext x
    simp only [O₁, O₂, S, mem_union, Set.mem_sdiff, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro (⟨hxp, hxB⟩ | ⟨hxp, hxA⟩) (rfl | ⟨⟨hxA', hxB'⟩, _⟩)
      · exact hxp rfl
      · exact hxB hxB'
      · exact hxp rfl
      · exact hxA hxA'
    · intro hx
      have hxp : x ≠ p := fun h ↦ hx (Or.inl h)
      by_cases hxB : x ∈ closure B
      · exact Or.inr ⟨hxp, fun hxA ↦ hx (Or.inr ⟨⟨hxA, hxB⟩, hxp⟩)⟩
      · exact Or.inl ⟨hxp, hxB⟩
  have hO₁sub : O₁ ⊆ closure A := fun x ⟨_, hxB⟩ ↦
    (hcl_univ ▸ mem_univ x : x ∈ closure A ∪ closure B).resolve_right hxB
  have hO₂sub : O₂ ⊆ closure B := fun x ⟨_, hxA⟩ ↦
    (hcl_univ ▸ mem_univ x : x ∈ closure A ∪ closure B).resolve_left hxA
  have hclO₁ : closure O₁ = closure A :=
    Subset.antisymm (closure_minimal hO₁sub isClosed_closure) (closure_mono hAO₁)
  have hclO₂ : closure O₂ = closure B :=
    Subset.antisymm (closure_minimal hO₂sub isClosed_closure) (closure_mono hBO₂)
  obtain ⟨htd, h1c, h2c, _, _, h1td, h2td, hcovF, _⟩ :=
    apex_two_td_cover_of_closed_separator hap hSsub hSc hO₁o hO₂o hO₁ne hO₂ne hOdisj hOcov
  have hinter_eq : (closure O₁ \ {p}) ∩ (closure O₂ \ {p}) = S := by
    rw [hclO₁, hclO₂]
    ext x; simp [S]; tauto
  exact ⟨S, O₁, O₂, hSsub, hScl_Y, hSc, hScl_X, htd, hO₁o, hO₂o, hO₁ne, hO₂ne, hOdisj, hOcov,
    h1c, h2c, h1td, h2td, hcovF, hinter_eq⟩

/-- Corollary: every nontrivial Polish biconnected space with `IsApexPoint X p`
(even without excluding a dispersion point) automatically admits a closed countable
dispersion set on `X` (`HasClosedCountableCore Set.univ`), ruling out the
no-closed-core regime. -/
theorem hasClosedCountableCore_univ_of_isApexPoint
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    {p : X} (hap : IsApexPoint X p) :
    HasClosedCountableCore (Set.univ : Set X) := by
  obtain ⟨S, _, _, _, _, hSc, hScl, htd, _⟩ :=
    exists_closed_countable_core_and_two_td_cover_of_isApexPoint hap
  refine ⟨insert p S, subset_univ _, hScl.preimage continuous_subtypeVal, hSc.insert p, ?_⟩
  have hEq : (Set.univ : Set X) \ insert p S = ({p} ∪ S)ᶜ := by ext x; simp
  rw [hEq]
  exact htd

/-- **Universal Non-Transversal on Polish Subspaces of `Y`:**
for every nondegenerate connected Polish subspace `W ⊆ {p}ᶜ` and every countable
`T ⊆ W`, there is a countable closed separator of `W` disjoint from `T`.
Note: for each such `W`, this gives a countable closed separator of `W`; upgrading
it to a dispersion set requires an additional argument (automatic for `W = Y` via
`apex_clopen_structure`). -/
theorem not_exists_countable_transversal_of_polish_subspace_compl_apex
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    {p : X} (hap : IsApexPoint X p)
    {W : Set X} [PolishSpace W] (hWsub : W ⊆ {p}ᶜ) (hWconn : IsPreconnected W)
    (hWnt : W.Nontrivial) {T : Set X} (hTc : T.Countable) (hTW : T ⊆ W) :
    ∃ S : Set W, ClosedSeparator S ∧ S.Countable ∧ Disjoint (Subtype.val '' S) T := by
  let : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  have hW_disc : ¬∀ C : Set X, C.Countable → C ⊆ W \ T → IsPreconnected (W \ C) := by
    intro hall
    let Y₀ := (Tᶜ : Set X)
    have hY₀g : IsGδ (Tᶜ : Set X) := Set.Countable.isGδ_compl hTc
    have : PolishSpace Y₀ := hY₀g.polishSpace
    have hTunc : ¬(Tᶜ : Set X).Countable := fun hc ↦
      not_countable_of_isOpen_nonempty isOpen_univ univ_nonempty
        ((hTc.union hc).mono fun x _ ↦ by
          by_cases hx : x ∈ T
          · exact Or.inl hx
          · exact Or.inr hx)
    have hY₀nt : (Tᶜ : Set X).Nontrivial := by
      by_contra hs; exact hTunc (Set.not_nontrivial_iff.mp hs).countable
    have : Nontrivial Y₀ := hY₀nt.coe_sort
    have : Nontrivial W := hWnt.coe_sort
    apply not_robust_pair (Subtype.val : Y₀ → X) (Subtype.val : W → X)
      IsEmbedding.subtypeVal IsEmbedding.subtypeVal
    · intro S hSc hSimg
      have hpT : p ∉ T := fun h ↦ hWsub (hTW h) rfl
      have hpS : p ∉ Subtype.val '' S := fun h ↦
        hWsub (by simpa [Subtype.range_coe] using hSimg h) rfl
      have hpTS : p ∉ T ∪ Subtype.val '' S := fun h ↦ h.elim hpT hpS
      have hconnX : IsPreconnected (T ∪ Subtype.val '' S)ᶜ :=
        (isApexPoint_iff_forall_countable_isPreconnected_compl p).mp hap
          (T ∪ Subtype.val '' S) (hTc.union (hSc.image _)) hpTS
      apply IsInducing.subtypeVal.isPreconnected_image.mp
      have hEq : Subtype.val '' Sᶜ = (T ∪ Subtype.val '' S)ᶜ := by
        rw [image_compl_eq_range_sdiff_image Subtype.val_injective, Subtype.range_coe]
        ext x
        simp only [Y₀, Set.mem_sdiff, mem_compl_iff, mem_union, not_or]
      exact hEq ▸ hconnX
    · intro S hSc hSimg
      have hsub : Subtype.val '' S ⊆ W \ T := by
        rintro x ⟨y, hyS, rfl⟩
        have hyT : y.val ∈ range (Subtype.val : Y₀ → X) := hSimg ⟨y, hyS, rfl⟩
        rw [Subtype.range_coe] at hyT
        exact ⟨y.property, hyT⟩
      have hconnX := hall (Subtype.val '' S) (hSc.image _) hsub
      apply IsInducing.subtypeVal.isPreconnected_image.mp
      rw [image_compl_eq_range_sdiff_image Subtype.val_injective, Subtype.range_coe]
      exact hconnX
  push Not at hW_disc
  obtain ⟨C, hCc, hCsub, hCdisc⟩ := hW_disc
  have : PreconnectedSpace W := isPreconnected_iff_preconnectedSpace.mp hWconn
  have : Nontrivial W := hWnt.coe_sort
  let CW : Set W := Subtype.val ⁻¹' C
  have hCWc : CW.Countable := hCc.preimage Subtype.val_injective
  have hCW_disc : ¬IsPreconnected (CWᶜ : Set W) := by
    intro hpre
    apply hCdisc
    have hEq : Subtype.val '' (CWᶜ : Set W) = W \ C := by
      ext x
      constructor
      · rintro ⟨y, hy, rfl⟩; exact ⟨y.property, hy⟩
      · rintro ⟨hxW, hxC⟩; exact ⟨⟨x, hxW⟩, hxC, rfl⟩
    exact hEq ▸ hpre.image Subtype.val continuous_subtypeVal.continuousOn
  obtain ⟨S, hSCW, hSsep⟩ := exists_closedSeparator_subset hCW_disc
  refine ⟨S, hSsep, hCWc.mono hSCW, ?_⟩
  rw [disjoint_left]
  rintro _ ⟨y, hyS, rfl⟩ hyT
  exact (hCsub (hSCW hyS)).2 hyT

/-- For any countable `B ⊆ {p}ᶜ`, there exists a closed countable dispersion set
`S ⊆ {p}ᶜ` disjoint from `B` with a clopen separation `({p} ∪ S)ᶜ = O₁ ∪ O₂`. -/
theorem exists_closed_countable_dispersion_disjoint_of_isApexPoint
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) {p : X} (hap : IsApexPoint X p)
    {B : Set X} (hBc : B.Countable) (hBsub : B ⊆ {p}ᶜ) :
    ∃ S O₁ O₂ : Set X,
      S ⊆ {p}ᶜ ∧ Disjoint S B ∧
      IsClosed (Subtype.val ⁻¹' S : Set ({p}ᶜ : Set X)) ∧ S.Countable ∧
      IsTotallyDisconnected (({p} ∪ S)ᶜ : Set X) ∧
      IsOpen O₁ ∧ IsOpen O₂ ∧ O₁.Nonempty ∧ O₂.Nonempty ∧ Disjoint O₁ O₂ ∧
      O₁ ∪ O₂ = ({p} ∪ S)ᶜ := by
  let : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  have hYopen : IsOpen ({p}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  have : PolishSpace ({p}ᶜ : Set X) := hYopen.polishSpace
  have hYconn : IsPreconnected ({p}ᶜ : Set X) :=
    isPreconnected_compl_singleton_of_biconnected_not_dispersion hnd p
  have hYunc : ¬({p}ᶜ : Set X).Countable :=
    not_countable_of_isOpen_nonempty hYopen (by
      obtain ⟨a, b, hab⟩ := exists_pair_ne X
      by_cases ha : a = p
      · exact ⟨b, fun h ↦ hab (ha.trans h.symm)⟩
      · exact ⟨a, ha⟩)
  have hYnt : ({p}ᶜ : Set X).Nontrivial := by
    by_contra hs; exact hYunc (Set.not_nontrivial_iff.mp hs).countable
  obtain ⟨SY, hSYsep, hSYc, hSYdisj⟩ :=
    not_exists_countable_transversal_of_polish_subspace_compl_apex hap Subset.rfl hYconn hYnt
      hBc hBsub
  obtain ⟨hSYcl, UY, VY, hUYo, hVYo, hUVdisj, ⟨u, hu⟩, ⟨v, hv⟩, hUVcov⟩ := hSYsep
  let S : Set X := Subtype.val '' SY
  let O₁ : Set X := Subtype.val '' UY
  let O₂ : Set X := Subtype.val '' VY
  have hSsub : S ⊆ {p}ᶜ := Subtype.coe_image_subset _ _
  have hScl : IsClosed (Subtype.val ⁻¹' S : Set ({p}ᶜ : Set X)) := by
    rw [preimage_image_eq _ Subtype.val_injective]; exact hSYcl
  have hSc : S.Countable := hSYc.image _
  have hO₁o : IsOpen O₁ := hYopen.isOpenMap_subtypeVal UY hUYo
  have hO₂o : IsOpen O₂ := hYopen.isOpenMap_subtypeVal VY hVYo
  have hO₁ne : O₁.Nonempty := ⟨u.val, u, hu, rfl⟩
  have hO₂ne : O₂.Nonempty := ⟨v.val, v, hv, rfl⟩
  have hOdisj : Disjoint O₁ O₂ := Set.disjoint_image_of_injective Subtype.val_injective hUVdisj
  have hOcov : O₁ ∪ O₂ = ({p} ∪ S)ᶜ := by
    ext x
    constructor
    · rintro (⟨y, hy, rfl⟩ | ⟨y, hy, rfl⟩)
      · rintro (hxp | ⟨z, hzS, hzEq⟩)
        · exact y.property hxp
        · have hyz : y = z := Subtype.ext hzEq.symm
          have hnotSY : y ∈ SYᶜ := by rw [← hUVcov]; exact Or.inl hy
          exact hnotSY (hyz ▸ hzS)
      · rintro (hxp | ⟨z, hzS, hzEq⟩)
        · exact y.property hxp
        · have hyz : y = z := Subtype.ext hzEq.symm
          have hnotSY : y ∈ SYᶜ := by rw [← hUVcov]; exact Or.inr hy
          exact hnotSY (hyz ▸ hzS)
    · intro hx
      have hxp : x ≠ p := fun h ↦ hx (Or.inl h)
      have hxSY : (⟨x, hxp⟩ : ({p}ᶜ : Set X)) ∈ SYᶜ := fun h ↦ hx (Or.inr ⟨⟨x, hxp⟩, h, rfl⟩)
      rcases (hUVcov.symm ▸ hxSY : (⟨x, hxp⟩ : ({p}ᶜ : Set X)) ∈ UY ∪ VY) with h | h
      · exact Or.inl ⟨⟨x, hxp⟩, h, rfl⟩
      · exact Or.inr ⟨⟨x, hxp⟩, h, rfl⟩
  obtain ⟨htd, _⟩ :=
    apex_two_td_cover_of_closed_separator hap hSsub hSc hO₁o hO₂o hO₁ne hO₂ne hOdisj hOcov
  exact ⟨S, O₁, O₂, hSsub, hSYdisj, hScl, hSc, htd, hO₁o, hO₂o, hO₁ne, hO₂ne, hOdisj, hOcov⟩

/-- **`ω₁` Pairwise Disjoint Closed Countable Dispersion Sets in `Y`:**
by transfinite recursion below `ω₁`, `{p}ᶜ` admits a family of `ω₁` pairwise disjoint
closed countable dispersion sets. -/
theorem exists_omega_one_disjoint_closed_cores_compl_apex
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) {p : X} (hap : IsApexPoint X p) :
    ∃ S : Set.Iio (Ordinal.omega 1 : Ordinal.{u}) → Set X,
      (∀ α, S α ⊆ {p}ᶜ ∧ IsClosed (Subtype.val ⁻¹' S α : Set ({p}ᶜ : Set X)) ∧
        (S α).Countable ∧ IsTotallyDisconnected (({p} ∪ S α)ᶜ : Set X)) ∧
      Pairwise (fun α β ↦ Disjoint (S α) (S β)) := by
  let ω₁ : Ordinal.{u} := Ordinal.omega 1
  let I := Set.Iio ω₁
  let P (S : Set X) : Prop :=
    S ⊆ {p}ᶜ ∧ IsClosed (Subtype.val ⁻¹' S : Set ({p}ᶜ : Set X)) ∧
    S.Countable ∧ IsTotallyDisconnected (({p} ∪ S)ᶜ : Set X)
  have hCountPred : ∀ α : I, Countable {β : I // β < α} := by
    intro α
    have hcnt : (Set.Iio α.val).Countable := Cardinal.countable_Iio_of_lt_omega_one α.property
    have : Countable (Set.Iio α.val) := hcnt.to_subtype
    exact Function.Injective.countable
      (f := fun β : {β : I // β < α} ↦ (⟨β.val.val, β.property⟩ : Set.Iio α.val))
      fun _ _ hEq ↦ Subtype.ext (Subtype.ext (Subtype.mk.inj hEq))
  let recStep : ∀ α : I, (∀ β : I, β < α → {S : Set X // P S}) → {S : Set X // P S} :=
    fun α ih ↦ by
      have : Countable {β : I // β < α} := hCountPred α
      let B : Set X := ⋃ β : {β : I // β < α}, (ih β.val β.property).val
      have hBc : B.Countable := Set.countable_iUnion fun β ↦ (ih β.val β.property).property.2.2.1
      have hBsub : B ⊆ {p}ᶜ := Set.iUnion_subset fun β ↦ (ih β.val β.property).property.1
      have hex := exists_closed_countable_dispersion_disjoint_of_isApexPoint hnd hap hBc hBsub
      exact ⟨Classical.choose hex, by
        obtain ⟨_, _, h1, _, h3, h4, h5, _⟩ := Classical.choose_spec hex
        exact ⟨h1, h3, h4, h5⟩⟩
  let F : I → {S : Set X // P S} := WellFounded.fix wellFounded_lt recStep
  refine ⟨fun α ↦ (F α).val, fun α ↦ (F α).property, ?_⟩
  have hdisj_lt : ∀ {γ δ : I}, γ < δ → Disjoint (F δ).val (F γ).val := by
    intro γ δ hlt
    have hFδ : F δ = recStep δ (fun η _ ↦ F η) := WellFounded.fix_eq wellFounded_lt recStep δ
    rw [hFδ]
    dsimp only [recStep]
    have : Countable {η : I // η < δ} := hCountPred δ
    have hspec := Classical.choose_spec (exists_closed_countable_dispersion_disjoint_of_isApexPoint
      hnd hap (Set.countable_iUnion fun η : {η : I // η < δ} ↦ (F η.val).property.2.2.1)
      (Set.iUnion_subset fun η : {η : I // η < δ} ↦ (F η.val).property.1))
    obtain ⟨_, _, _, hdisjB, _⟩ := hspec
    exact hdisjB.mono_right (Set.subset_iUnion (fun η : {η : I // η < δ} ↦ (F η.val).val)
      ⟨γ, hlt⟩)
  intro α β hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · exact (hdisj_lt hlt).symm
  · exact hdisj_lt hgt

/-- Every countable separator of the punctured space contains a locally finite
sequence of disjoint closed dispersion sets, realized as relative frontiers of open
sets with pairwise disjoint closures in that space. The separator need not be closed. -/
theorem exists_locallyFinite_cells_inside
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    {p : X} (hap : IsApexPoint X p)
    {D : Set X} (hD : D.Countable) (hdisc : ¬IsPreconnected (({p} ∪ D)ᶜ : Set X)) :
    ∃ O : ℕ → Set X,
      (∀ n, IsOpen (O n) ∧ (O n).Nonempty ∧ O n ⊆ {p}ᶜ) ∧
      (∀ n, IsPreconnected (insert p (O n)) ∧ p ∈ closure (O n)) ∧
      (∀ n, IsTotallyDisconnected (closure (O n) \ {p})) ∧
      (∀ m n, m ≠ n → closure (O m) ∩ closure (O n) = {p}) ∧
      (∀ n, IsClosed (Subtype.val ⁻¹' (frontier (O n) \ {p}) : Set ({p}ᶜ : Set X)) ∧
        (frontier (O n) \ {p}).Countable ∧
        IsTotallyDisconnected (({p} ∪ (frontier (O n) \ {p}))ᶜ : Set X)) ∧
      Pairwise (fun m n ↦ Disjoint (frontier (O m) \ {p}) (frontier (O n) \ {p})) ∧
      (∀ n, frontier (O n) \ {p} ⊆ D) ∧
      LocallyFinite (fun n ↦ (Subtype.val ⁻¹' (frontier (O n) \ {p}) : Set ({p}ᶜ : Set X))) := by
  obtain ⟨R, hr, hR⟩ := exists_closedSeparator_subset hdisc
  have hrc := ((countable_singleton p).union hD).mono hr
  have hp := hap R hR hrc
  obtain ⟨_, H, V, ho, hv, hHV, hn, hvn, he⟩ := hR
  let S := R \ {p}
  have hS : S ⊆ {p}ᶜ := fun _ hx ↦ hx.2
  have hc : S.Countable := hrc.mono sdiff_subset
  have hSD : S ⊆ D := fun _ hx ↦ (hr hx.1).resolve_left hx.2
  have hEq : R = {p} ∪ S := by
    ext x
    by_cases h : x = p
    · simp [h, hp]
    · simp [S, h]
  rw [hEq] at he
  have ht : IsClosed ({p} ∪ S) := isOpen_compl_iff.mp (he ▸ ho.union hv)
  have hH : Conj5OrderedCuts.Piece ({p} ∪ S) {p} H := by
    refine ⟨ho, hn, disjoint_left.mpr (fun x hx hp ↦ ?_), ?_, ?_⟩
    · exact (show x ∈ ({p} ∪ S)ᶜ by rw [← he]; exact Or.inl hx) (Or.inl hp)
    · rintro x ⟨hx, h⟩
      by_contra h'
      have hy : x ∈ H ∪ V := he.symm ▸ (show x ∈ ({p} ∪ S)ᶜ from h')
      obtain ⟨z, hzv, hzh⟩ := mem_closure_iff.mp hx V hv (hy.resolve_left h)
      exact disjoint_left.mp hHV hzh hzv
    · exact (apex_two_td_cover_of_closed_separator hap hS hc ho hv hn hvn hHV he).2.2.2.2.2.1
  obtain ⟨O, hO, hmeet, hloc⟩ := hH.sequence ht ((countable_singleton p).union hc)
  have hOo := fun n ↦ (hO n).op
  have hcell_ne := fun n ↦ (hO n).ne
  have hOsub : ∀ n, O n ⊆ {p}ᶜ := fun n _ hx ↦ disjoint_left.mp (hO n).away hx
  have hcell_disj : Pairwise (fun m n ↦ Disjoint (closure (O m) \ {p}) (closure (O n) \ {p})) := by
    intro m n hmn
    apply disjoint_left.mpr
    rintro x ⟨hm, hx⟩ ⟨hn', _⟩
    apply hx
    rcases lt_or_gt_of_ne hmn with h | h
    · exact hmeet m n h ⟨hm, hn'⟩
    · exact hmeet n m h ⟨hn', hm⟩
  have hfr : ∀ n, frontier (O n) \ {p} ⊆ S := by
    intro n
    rw [frontier, (hOo n).interior_eq]
    exact fun _ hx ↦ ((hO n).bd hx.1).resolve_left hx.2
  have hcl_open : ∀ n,
      IsPreconnected (insert p (O n)) ∧ p ∈ closure (O n) ∧
      IsTotallyDisconnected (closure (O n) \ {p}) ∧
      (frontier (O n) \ {p}).Countable ∧
      IsTotallyDisconnected (({p} ∪ (frontier (O n) \ {p}))ᶜ : Set X) := by
    intro n
    let E : Set X := frontier (O n) \ {p}
    have hEc : E.Countable := hc.mono (hfr n)
    have hEsub : E ⊆ {p}ᶜ := fun _ h ↦ h.2
    let O₂ : Set X := ({p}ᶜ : Set X) \ closure (O n)
    have hO₂o : IsOpen O₂ := isClosed_singleton.isOpen_compl.sdiff isClosed_closure
    have hO₂ne : O₂.Nonempty := by
      obtain ⟨y, hy⟩ := hcell_ne (n + 1)
      refine ⟨y, hOsub (n + 1) hy, fun hycl ↦ ?_⟩
      exact Set.disjoint_left.mp (hcell_disj (Nat.ne_of_lt (Nat.lt_succ_self n)))
        ⟨hycl, hOsub (n + 1) hy⟩ ⟨subset_closure hy, hOsub (n + 1) hy⟩
    have hOdisj : Disjoint (O n) O₂ :=
      disjoint_left.mpr fun _ hxO hx2 ↦ hx2.2 (subset_closure hxO)
    have hOcov : O n ∪ O₂ = ({p} ∪ E)ᶜ := by
      ext x
      simp only [O₂, E, frontier, (hOo n).interior_eq, mem_union, Set.mem_sdiff, mem_compl_iff,
        mem_singleton_iff]
      constructor
      · rintro (hxO | ⟨hxp, hxcl⟩) (rfl | ⟨⟨_, hxnotO⟩, _⟩)
        · exact hOsub n hxO rfl
        · exact hxnotO hxO
        · exact hxp rfl
        · exact hxcl ‹_›
      · intro hx
        have hxp : x ≠ p := fun h ↦ hx (Or.inl h)
        by_cases hxO : x ∈ O n
        · exact Or.inl hxO
        · right
          exact ⟨hxp, fun hxcl ↦ hx (Or.inr ⟨⟨hxcl, hxO⟩, hxp⟩)⟩
    have hres := apex_two_td_cover_of_closed_separator hap hEsub hEc (hOo n) hO₂o
      (hcell_ne n) hO₂ne hOdisj hOcov
    exact ⟨hres.2.1, hres.2.2.2.1, hres.2.2.2.2.2.1, hEc, hres.1⟩
  refine ⟨O, fun n ↦ ⟨hOo n, hcell_ne n, hOsub n⟩,
    fun n ↦ ⟨(hcl_open n).1, (hcl_open n).2.1⟩,
    fun n ↦ (hcl_open n).2.2.1, ?_, ?_, ?_, fun n ↦ (hfr n).trans hSD, ?_⟩
  · intro m n hne
    ext x
    constructor
    · rintro ⟨hxm, hxn⟩
      by_contra hxp
      exact Set.disjoint_left.mp (hcell_disj hne) ⟨hxm, hxp⟩ ⟨hxn, hxp⟩
    · rintro rfl
      exact ⟨(hcl_open m).2.1, (hcl_open n).2.1⟩
  · intro n
    refine ⟨?_, (hcl_open n).2.2.2.1, (hcl_open n).2.2.2.2⟩
    have hEq : (Subtype.val ⁻¹' (frontier (O n) \ {p}) : Set ({p}ᶜ : Set X)) =
        Subtype.val ⁻¹' frontier (O n) := by ext z; simp
    rw [hEq]
    exact isClosed_frontier.preimage continuous_subtypeVal
  · intro m n hne
    have hmono : ∀ k, frontier (O k) \ {p} ⊆ closure (O k) \ {p} := fun k _ h ↦ ⟨h.1.1, h.2⟩
    exact (hcell_disj hne).mono (hmono m) (hmono n)
  · intro x
    obtain ⟨A, ha, hfin⟩ := hloc x.val x.property
    refine ⟨Subtype.val ⁻¹' A, continuous_subtypeVal.continuousAt ha, hfin.subset ?_⟩
    rintro n ⟨y, hy, hya⟩
    exact ⟨y.val, ⟨hy.1.1, Or.inr (hfr n hy)⟩, hya⟩

private theorem not_preconnected_of_countable_dispersion
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X] {T : Set X}
    (hc : T.Countable) (ht : IsTotallyDisconnected Tᶜ) : ¬IsPreconnected Tᶜ := by
  intro h
  have hs := (ht _ Subset.rfl h).closure
  rw [(dense_compl_of_countable hc).closure_eq] at hs
  exact Set.nontrivial_univ.not_subsingleton hs

/-- In the punctured space, removing any compact part of a countable dispersion set
leaves a dispersion set. Equivalently, no nondegenerate connected subset can have
relatively compact trace on a countable dispersion set there. -/
theorem dispersion_sdiff_compact [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    {p : X} (hap : IsApexPoint X p) {D K : Set X} (hd : D.Countable)
    (ht : IsTotallyDisconnected (({p} ∪ D)ᶜ : Set X))
    (hk : IsCompact K) (hkp : p ∉ K) :
    IsTotallyDisconnected (({p} ∪ (D \ K))ᶜ : Set X) := by
  obtain ⟨O, _, _, _, _, hs, _, hsub, hl⟩ := exists_locallyFinite_cells_inside hap hd
    (not_preconnected_of_countable_dispersion ((countable_singleton p).union hd) ht)
  have hK : IsCompact (Subtype.val ⁻¹' K : Set ({p}ᶜ : Set X)) := by
    apply IsInducing.subtypeVal.isCompact_preimage' hk
    rw [Subtype.range_coe]
    rintro x hx rfl
    exact hkp hx
  obtain ⟨n, hn⟩ := (hl.finite_nonempty_inter_compact hK).bddAbove
  intro C hC hconn
  apply (hs (n + 1)).2.2 C _ hconn
  rintro x hxC (hp | hx)
  · exact hC hxC (Or.inl hp)
  apply hC hxC
  right
  refine ⟨hsub (n + 1) hx, fun hxK ↦ ?_⟩
  exact Nat.not_succ_le_self n (hn ⟨⟨x, hx.2⟩, hx, hxK⟩)

/-- In the complement of an apex there are infinitely many open sets with pairwise
disjoint closures. Their relative frontiers are locally finite closed countable dispersion sets
which simultaneously avoid a prescribed countable set. -/
theorem exists_locallyFinite_cells_avoiding
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) {p : X} (hap : IsApexPoint X p)
    {B : Set X} (hBc : B.Countable) (hBsub : B ⊆ {p}ᶜ) :
    ∃ O : ℕ → Set X,
      (∀ n, IsOpen (O n) ∧ (O n).Nonempty ∧ O n ⊆ {p}ᶜ) ∧
      (∀ n, IsPreconnected (insert p (O n)) ∧ p ∈ closure (O n)) ∧
      (∀ n, IsTotallyDisconnected (closure (O n) \ {p})) ∧
      (∀ m n, m ≠ n → closure (O m) ∩ closure (O n) = {p}) ∧
      (∀ n, IsClosed (Subtype.val ⁻¹' (frontier (O n) \ {p}) : Set ({p}ᶜ : Set X)) ∧
        (frontier (O n) \ {p}).Countable ∧
        IsTotallyDisconnected (({p} ∪ (frontier (O n) \ {p}))ᶜ : Set X)) ∧
      Pairwise (fun m n ↦ Disjoint (frontier (O m) \ {p}) (frontier (O n) \ {p})) ∧
      (∀ n, Disjoint (frontier (O n) \ {p}) B) ∧
      LocallyFinite (fun n ↦ (Subtype.val ⁻¹' (frontier (O n) \ {p}) : Set ({p}ᶜ : Set X))) := by
  obtain ⟨S, _, _, _, hd, _, hc, ht, _⟩ :=
    exists_closed_countable_dispersion_disjoint_of_isApexPoint hnd hap hBc hBsub
  obtain ⟨O, ho, hn, ht', hi, hs, hp, hsub, hl⟩ := exists_locallyFinite_cells_inside hap hc
    (not_preconnected_of_countable_dispersion ((countable_singleton p).union hc) ht)
  exact ⟨O, ho, hn, ht', hi, hs, hp, fun n ↦ hd.mono_left (hsub n), hl⟩

/-- **Infinite Disjoint-Closure Open Cells and Dispersion Boundaries in `Y`:**
there exists a sequence of pairwise disjoint nonempty open cells `O n ⊆ {p}ᶜ` such that:
1. `insert p (O n)` is preconnected and `p ∈ closure (O n)`;
2. `closure (O n) \ {p}` is totally disconnected;
3. `closure (O m) ∩ closure (O n) = {p}` for all `m ≠ n` (disjoint closures in `{p}ᶜ`);
4. the `Y`-frontiers `E n := frontier (O n) \ {p}` are pairwise disjoint closed
   countable dispersion sets of `{p}ᶜ`. -/
theorem exists_infinite_disjoint_closed_cells_and_cores_of_isApexPoint
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) {p : X} (hap : IsApexPoint X p) :
    ∃ O : ℕ → Set X,
      (∀ n, IsOpen (O n) ∧ (O n).Nonempty ∧ O n ⊆ {p}ᶜ) ∧
      (∀ n, IsPreconnected (insert p (O n)) ∧ p ∈ closure (O n)) ∧
      (∀ n, IsTotallyDisconnected (closure (O n) \ {p})) ∧
      (∀ m n, m ≠ n → closure (O m) ∩ closure (O n) = {p}) ∧
      (∀ n, IsClosed (Subtype.val ⁻¹' (frontier (O n) \ {p}) : Set ({p}ᶜ : Set X)) ∧
        (frontier (O n) \ {p}).Countable ∧
        IsTotallyDisconnected (({p} ∪ (frontier (O n) \ {p}))ᶜ : Set X)) ∧
      Pairwise (fun m n ↦ Disjoint (frontier (O m) \ {p}) (frontier (O n) \ {p})) := by
  obtain ⟨O, h₁, h₂, h₃, h₄, h₅, h₆, _⟩ :=
    exists_locallyFinite_cells_avoiding hnd hap countable_empty (empty_subset _)
  exact ⟨O, h₁, h₂, h₃, h₄, h₅, h₆⟩

/-- **Hereditary Clopen-Trace Dispersion:**
for every Polish preconnected `W ⊆ {p}ᶜ`, every countable `C ⊆ {p}ᶜ`, and every
nonempty proper clopen `H` of `({p} ∪ C)ᶜ`, `W ∩ Subtype.val '' H` contains a
countable dispersion set of `W`. -/
theorem exists_countable_dispersion_subset_inter_clopen_of_isApexPoint
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    {p : X} (hap : IsApexPoint X p)
    {W : Set X} [PolishSpace W] (hWsub : W ⊆ {p}ᶜ) (hWconn : IsPreconnected W)
    {C : Set X} (hCc : C.Countable) (hpC : p ∉ C)
    {H : Set (({p} ∪ C)ᶜ : Set X)} (hHcl : IsClopen H) (hHne : H.Nonempty) (hHcne : Hᶜ.Nonempty) :
    ∃ D : Set X, D.Countable ∧ D ⊆ W ∩ Subtype.val '' H ∧ IsTotallyDisconnected (W \ D) := by
  let : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  let A : Set X := Subtype.val '' H
  obtain ⟨U, hUo, hUH⟩ := isOpen_induced_iff.mp hHcl.isOpen
  obtain ⟨V, hVo, hVH⟩ := isOpen_induced_iff.mp hHcl.compl.isOpen
  have hA_eq : A = U ∩ ({p} ∪ C)ᶜ := by
    ext x
    constructor
    · rintro ⟨z, hzH, rfl⟩
      exact ⟨show z ∈ Subtype.val ⁻¹' U by rwa [hUH], z.property⟩
    · rintro ⟨hxU, hxC⟩
      exact ⟨⟨x, hxC⟩, hUH ▸ hxU, rfl⟩
  have hA_gdelta : IsGδ A := by
    rw [hA_eq]
    exact hUo.isGδ.inter (Set.Countable.isGδ_compl ((countable_singleton p).union hCc))
  have hpA_gdelta : IsGδ (insert p A : Set X) := by
    rw [insert_eq]
    exact isClosed_singleton.isGδ.union hA_gdelta
  have : PolishSpace (insert p A : Set X) := hpA_gdelta.polishSpace
  have hpA_conn : IsPreconnected (insert p A) :=
    (apex_clopen_structure hap hCc hpC hHcl hHne hHcne).1
  obtain ⟨D, hDc, hDsub, hDdisp⟩ :=
    exists_countable_dispersion_subset_inter_of_polish_biconnected hWconn hpA_conn
  have hpD : p ∉ D := fun hp ↦ hWsub (hDsub hp).1 rfl
  have hDsub' : D ⊆ W ∩ A := fun x hxD ↦
    ⟨(hDsub hxD).1, ((hDsub hxD).2).resolve_left fun hEq ↦ hpD (hEq ▸ hxD)⟩
  rcases hDdisp with hWtd | hpAtd
  · exact ⟨D, hDc, hDsub', hWtd⟩
  · exfalso
    let C' : Set X := C ∪ D
    have hC'c : C'.Countable := hCc.union hDc
    have hpC' : p ∉ C' := fun h ↦ h.elim hpC hpD
    let H' : Set (({p} ∪ C')ᶜ : Set X) := Subtype.val ⁻¹' U
    have hH'_val : Subtype.val '' H' = A \ D := by
      ext x
      constructor
      · rintro ⟨z, hzU, rfl⟩
        have hzC : z.val ∈ ({p} ∪ C)ᶜ := by
          rintro (h1 | h2)
          · exact z.property (Or.inl h1)
          · exact z.property (Or.inr (Or.inl h2))
        have hzD : z.val ∉ D := fun h ↦ z.property (Or.inr (Or.inr h))
        exact ⟨hA_eq ▸ ⟨hzU, hzC⟩, hzD⟩
      · rintro ⟨hxA, hxD⟩
        obtain ⟨hxU, hxC⟩ := hA_eq ▸ hxA
        have hxC' : x ∈ ({p} ∪ C')ᶜ := by
          rintro (h1 | h2 | h3)
          · exact hxC (Or.inl h1)
          · exact hxC (Or.inr h2)
          · exact hxD h3
        exact ⟨⟨x, hxC'⟩, hxU, rfl⟩
    have hH'cl : IsClopen H' := by
      refine ⟨?_, hUo.preimage continuous_subtypeVal⟩
      rw [← isOpen_compl_iff]
      have hEq : H'ᶜ = Subtype.val ⁻¹' V := by
        ext z
        have hzC : z.val ∈ ({p} ∪ C)ᶜ := by
          rintro (h1 | h2)
          · exact z.property (Or.inl h1)
          · exact z.property (Or.inr (Or.inl h2))
        have hzU_iff : z.val ∈ U ↔ (⟨z.val, hzC⟩ : (({p} ∪ C)ᶜ : Set X)) ∈ H := by
          change (⟨z.val, hzC⟩ : (({p} ∪ C)ᶜ : Set X)) ∈ Subtype.val ⁻¹' U ↔ _
          rw [hUH]
        have hzV_iff : z.val ∈ V ↔ (⟨z.val, hzC⟩ : (({p} ∪ C)ᶜ : Set X)) ∈ Hᶜ := by
          change (⟨z.val, hzC⟩ : (({p} ∪ C)ᶜ : Set X)) ∈ Subtype.val ⁻¹' V ↔ _
          rw [hVH]
        change z.val ∉ U ↔ z.val ∈ V
        rw [hzU_iff, hzV_iff]; rfl
      rw [hEq]
      exact hVo.preimage continuous_subtypeVal
    have hH'ne : H'.Nonempty := by
      obtain ⟨u, huH⟩ := hHne
      have huA : u.val ∈ A := ⟨u, huH, rfl⟩
      have huU : u.val ∈ U := (hA_eq ▸ huA).1
      obtain ⟨y, hyU, hyC'⟩ :=
        (dense_iff_inter_open.mp (dense_compl_of_countable ((countable_singleton p).union hC'c)))
          U hUo ⟨u.val, huU⟩
      exact ⟨⟨y, hyC'⟩, hyU⟩
    have hH'cne : H'ᶜ.Nonempty := by
      obtain ⟨v, hvHc⟩ := hHcne
      have hvV : v.val ∈ V := by change v ∈ Subtype.val ⁻¹' V; rwa [hVH]
      obtain ⟨y, hyV, hyC'⟩ :=
        (dense_iff_inter_open.mp (dense_compl_of_countable ((countable_singleton p).union hC'c)))
          V hVo ⟨v.val, hvV⟩
      refine ⟨⟨y, hyC'⟩, fun hyU ↦ ?_⟩
      have hyC : y ∈ ({p} ∪ C)ᶜ := by
        rintro (h1 | h2)
        · exact hyC' (Or.inl h1)
        · exact hyC' (Or.inr (Or.inl h2))
      have h1 : (⟨y, hyC⟩ : (({p} ∪ C)ᶜ : Set X)) ∈ H := hUH ▸ hyU
      have h2 : (⟨y, hyC⟩ : (({p} ∪ C)ᶜ : Set X)) ∈ Hᶜ := hVH ▸ hyV
      exact h2 h1
    have hconn' := (apex_clopen_structure hap hC'c hpC' hH'cl hH'ne hH'cne).1
    rw [hH'_val] at hconn'
    have hEq_sdiff : insert p (A \ D) = insert p A \ D := by
      ext x; by_cases hx : x = p <;> simp [hx, hpD]
    rw [hEq_sdiff] at hconn'
    obtain ⟨w, hwH'⟩ := hH'ne
    have hwAD : w.val ∈ A \ D := hH'_val ▸ ⟨w, hwH', rfl⟩
    have hwp : p ≠ w.val := fun h ↦ w.property (Or.inl h.symm)
    exact hwp (hpAtd (insert p A \ D) Subset.rfl hconn' ⟨Or.inl rfl, hpD⟩
      ⟨Or.inr hwAD.1, hwAD.2⟩)

/-- Corollary: every nondegenerate connected Polish subspace `W ⊆ {p}ᶜ` meets every
nonempty proper clopen `H` of `({p} ∪ C)ᶜ` (for countable `C ⊆ {p}ᶜ`). -/
theorem inter_clopen_nonempty_of_isPreconnected_compl_apex
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    {p : X} (hap : IsApexPoint X p)
    {W : Set X} [PolishSpace W] (hWsub : W ⊆ {p}ᶜ) (hWconn : IsPreconnected W)
    (hWnt : W.Nontrivial) {C : Set X} (hCc : C.Countable) (hpC : p ∉ C)
    {H : Set (({p} ∪ C)ᶜ : Set X)} (hHcl : IsClopen H) (hHne : H.Nonempty) (hHcne : Hᶜ.Nonempty) :
    (W ∩ Subtype.val '' H).Nonempty := by
  obtain ⟨D, _, hDsub, hWtd⟩ :=
    exists_countable_dispersion_subset_inter_clopen_of_isApexPoint hap hWsub hWconn hCc hpC
      hHcl hHne hHcne
  by_contra hEmpty
  have hDempty : D = ∅ := Set.eq_empty_of_subset_empty
    (hDsub.trans (Set.not_nonempty_iff_eq_empty.mp hEmpty).subset)
  rw [hDempty, sdiff_empty] at hWtd
  obtain ⟨a, ha, b, hb, hab⟩ := hWnt
  exact hab (hWtd W Subset.rfl hWconn ha hb)

/-- **Zero-Puncture Urysohn Dispersion-Fiber Map on `Y`:**
there exists a continuous function `g : ({p}ᶜ : Set X) → ℝ` with values in `[0, 1]`
such that:
1. every nondegenerate preconnected `M ⊆ {p}ᶜ` maps onto `[0, 1]` under `g`
   (no punctures, no Polish hypothesis on `M`);
2. for every `t ∈ Ioo 0 1`, the closed half-bands `{y | g y ≤ t}` and `{y | t ≤ g y}`
   are totally disconnected;
3. for every `t ∈ Ioo 0 1`, the fiber `g ⁻¹' {t}` is a closed totally disconnected
   dispersion set of `{p}ᶜ`. -/
theorem exists_urysohn_dispersion_fibers_compl_apex
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) {p : X} (hap : IsApexPoint X p) :
    ∃ g : ({p}ᶜ : Set X) → ℝ,
      Continuous g ∧
      (∀ y, g y ∈ Icc (0 : ℝ) 1) ∧
      (∀ M : Set X, M ⊆ {p}ᶜ → IsPreconnected M → M.Nontrivial →
        Icc (0 : ℝ) 1 ⊆ g '' (Subtype.val ⁻¹' M)) ∧
      (∀ t ∈ Ioo (0 : ℝ) 1,
        IsTotallyDisconnected (Subtype.val '' {y : ({p}ᶜ : Set X) | g y ≤ t}) ∧
        IsTotallyDisconnected (Subtype.val '' {y : ({p}ᶜ : Set X) | t ≤ g y}) ∧
        IsClosed (g ⁻¹' {t}) ∧
        IsTotallyDisconnected (Subtype.val '' (g ⁻¹' {t})) ∧
        IsTotallyDisconnected (Subtype.val '' (g ⁻¹' {t})ᶜ)) := by
  obtain ⟨O, hOopen, hOconn, _, hOdisj, _, _⟩ :=
    exists_infinite_disjoint_closed_cells_and_cores_of_isApexPoint hnd hap
  let Y := ({p}ᶜ : Set X)
  let F₀ : Set Y := Subtype.val ⁻¹' closure (O 0)
  let F₁ : Set Y := Subtype.val ⁻¹' closure (O 1)
  have hF₀cl : IsClosed F₀ := isClosed_closure.preimage continuous_subtypeVal
  have hF₁cl : IsClosed F₁ := isClosed_closure.preimage continuous_subtypeVal
  have hFdisj : Disjoint F₀ F₁ := by
    rw [disjoint_left]
    intro y hy0 hy1
    have hEq := hOdisj 0 1 (by decide)
    have : y.val ∈ ({p} : Set X) := hEq ▸ ⟨hy0, hy1⟩
    exact y.property this
  obtain ⟨g, hg0, hg1, hgrange⟩ :=
    exists_continuous_zero_one_of_isClosed hF₀cl hF₁cl hFdisj
  have hO0nt : (insert p (O 0)).Nontrivial := by
    obtain ⟨a, ha⟩ := (hOopen 0).2.1
    exact ⟨p, mem_insert p _, a, Or.inr ha, fun h ↦ (hOopen 0).2.2 ha h.symm⟩
  have hO1nt : (insert p (O 1)).Nontrivial := by
    obtain ⟨a, ha⟩ := (hOopen 1).2.1
    exact ⟨p, mem_insert p _, a, Or.inr ha, fun h ↦ (hOopen 1).2.2 ha h.symm⟩
  refine ⟨g, g.continuous, hgrange, ?_, ?_⟩
  · intro M hMsub hMconn hMnt
    have hM0 : (M ∩ O 0).Nonempty := by
      by_contra hEmpty
      have hdisj : Disjoint M (insert p (O 0)) := by
        rw [disjoint_left]
        rintro x hxM (rfl | hx0)
        · exact hMsub hxM rfl
        · exact hEmpty ⟨x, hxM, hx0⟩
      exact hMnt.not_subsingleton
        ((BiconnectedSpace.subsingleton_or_subsingleton hMconn (hOconn 0).1 hdisj).resolve_right
          hO0nt.not_subsingleton)
    have hM1 : (M ∩ O 1).Nonempty := by
      by_contra hEmpty
      have hdisj : Disjoint M (insert p (O 1)) := by
        rw [disjoint_left]
        rintro x hxM (rfl | hx1)
        · exact hMsub hxM rfl
        · exact hEmpty ⟨x, hxM, hx1⟩
      exact hMnt.not_subsingleton
        ((BiconnectedSpace.subsingleton_or_subsingleton hMconn (hOconn 1).1 hdisj).resolve_right
          hO1nt.not_subsingleton)
    obtain ⟨x₀, hx₀M, hx₀O⟩ := hM0
    obtain ⟨x₁, hx₁M, hx₁O⟩ := hM1
    have h0mem : (0 : ℝ) ∈ g '' (Subtype.val ⁻¹' M) :=
      ⟨⟨x₀, hMsub hx₀M⟩, hx₀M, hg0 (subset_closure hx₀O)⟩
    have h1mem : (1 : ℝ) ∈ g '' (Subtype.val ⁻¹' M) :=
      ⟨⟨x₁, hMsub hx₁M⟩, hx₁M, hg1 (subset_closure hx₁O)⟩
    have hMsub_conn : IsPreconnected (Subtype.val ⁻¹' M : Set Y) := by
      apply IsInducing.subtypeVal.isPreconnected_image.mp
      rwa [Subtype.image_preimage_coe, inter_eq_right.mpr hMsub]
    exact (hMsub_conn.image g g.continuous.continuousOn).Icc_subset h0mem h1mem
  · intro t ⟨ht0, ht1⟩
    have hle_td : IsTotallyDisconnected (Subtype.val '' {y : Y | g y ≤ t}) := by
      intro K hKsub hKconn
      have hdisj : Disjoint K (insert p (O 1)) := by
        rw [disjoint_left]
        rintro x hxK (rfl | hx1)
        · rcases hKsub hxK with ⟨y, _, hyEq⟩; exact y.property hyEq
        · rcases hKsub hxK with ⟨y, hy_le, rfl⟩
          have hy_le' : g y ≤ t := hy_le
          have hy1 : g y = 1 := hg1 (subset_closure hx1)
          linarith
      exact (BiconnectedSpace.subsingleton_or_subsingleton hKconn (hOconn 1).1 hdisj).resolve_right
        hO1nt.not_subsingleton
    have hge_td : IsTotallyDisconnected (Subtype.val '' {y : Y | t ≤ g y}) := by
      intro K hKsub hKconn
      have hdisj : Disjoint K (insert p (O 0)) := by
        rw [disjoint_left]
        rintro x hxK (rfl | hx0)
        · rcases hKsub hxK with ⟨y, _, hyEq⟩; exact y.property hyEq
        · rcases hKsub hxK with ⟨y, hy_ge, rfl⟩
          have hy_ge' : t ≤ g y := hy_ge
          have hy0 : g y = 0 := hg0 (subset_closure hx0)
          linarith
      exact (BiconnectedSpace.subsingleton_or_subsingleton hKconn (hOconn 0).1 hdisj).resolve_right
        hO0nt.not_subsingleton
    have hfib_cl : IsClosed (g ⁻¹' {t}) := isClosed_singleton.preimage g.continuous
    have hfib_td : IsTotallyDisconnected (Subtype.val '' (g ⁻¹' {t})) := fun K hKsub hKconn ↦
      hle_td K (hKsub.trans (image_mono fun _ hy ↦ show g _ ≤ t from le_of_eq hy)) hKconn
    have hcompl_td : IsTotallyDisconnected (Subtype.val '' (g ⁻¹' {t})ᶜ) := by
      intro K hKsub hKconn
      have hU_open : IsOpen (Subtype.val '' {y : Y | g y < t}) :=
        isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal _
          (isOpen_Iio.preimage g.continuous)
      have hV_open : IsOpen (Subtype.val '' {y : Y | t < g y}) :=
        isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal _
          (isOpen_Ioi.preimage g.continuous)
      have hUV_disj : Disjoint (Subtype.val '' {y : Y | g y < t})
          (Subtype.val '' {y : Y | t < g y}) := by
        rw [disjoint_left]
        rintro _ ⟨y, hylt, rfl⟩ ⟨z, hzgt, hEq⟩
        have hylt' : g y < t := hylt
        have hzgt' : t < g z := hzgt
        have hyz : y = z := Subtype.ext hEq.symm
        linarith [hyz ▸ hylt']
      have hKcov : K ⊆ Subtype.val '' {y : Y | g y < t} ∪ Subtype.val '' {y : Y | t < g y} := by
        intro x hxK
        obtain ⟨y, hyne, rfl⟩ := hKsub hxK
        rcases lt_or_gt_of_ne hyne with h | h
        · exact Or.inl ⟨y, h, rfl⟩
        · exact Or.inr ⟨y, h, rfl⟩
      rcases hKconn.subset_or_subset hU_open hV_open hUV_disj hKcov with hKU | hKV
      · exact hle_td K (hKU.trans (image_mono fun y (hy : g y < t) ↦ show g y ≤ t from le_of_lt hy))
          hKconn
      · exact hge_td K (hKV.trans (image_mono fun y (hy : t < g y) ↦ show t ≤ g y from le_of_lt hy))
          hKconn
    exact ⟨hle_td, hge_td, hfib_cl, hfib_td, hcompl_td⟩

end TopologyByExample.Conj5ApexObstruction
