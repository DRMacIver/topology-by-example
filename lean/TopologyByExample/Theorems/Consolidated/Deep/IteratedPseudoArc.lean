/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoArc

/-!
# Iterated Pseudo-Arc Colimit (`TBE-OP-5178`, `5194`, `5220`, `5264`, `5304`)

This module constructs `IteratedPseudoArc`, a countable isometric direct limit of compact metric
spaces built by iteratively attaching scaled isometric copies of the pseudo-arc
`PseudoArcConstruction.Space` between all distinct pairs in nested finite `1 / 2 ^ n`-nets.

## Key properties

* `metricSpace` (`MetrizableSpace`, hence `RegularSpace`, `NormalSpace`, `CompletelyNormalSpace`)
* `sigmaCompactSpace`: countable union of the compact metric stages `K_n`
* `separableSpace` (and hence `SecondCountableTopology`): countable union of the finite nets
* `preconnectedSpace`: increasing union of connected stages `K_n`
* `locallyConnectedSpace`: any two points within `1 / 2 ^ m₀` are joined inside an `ε`-ball by two
  geometric chains of attached pseudo-arcs plus a connecting pseudo-arc at level `N ≥ m₀`
* `totallyPathDisconnectedSpace`: `IteratedPseudoArc` is a countable union of compact
  totally-path-disconnected pieces (scaled copies of the pseudo-arc), so every continuous path into
  it is constant by the Baire Category Theorem applied to the set of non-locally-constant times
* `not_pathPreconnectedSpace` and `not_locallyPathConnectedSpace` (as the space is nontrivial and
  totally path disconnected)

This solves five frontier targets (`113` monograph rows):
* `TBE-OP-5178`, `TBE-OP-5194`, `TBE-OP-5220`, `TBE-OP-5264`, `TBE-OP-5304`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).

This module was split out by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-! ## 1. Baire Arc-Free Lemma -/

/-- If `γ : C(I, X)` is locally constant off a closed set `B ⊆ I` and maps `B ∩ J` into `S` on an
open ball `J = {|s - t₀| < δ}` centred at `t₀ ∈ B`, then `γ` maps all of `J` into `S`. -/
private theorem mem_of_locally_constant_off_closed {X : Type*} [TopologicalSpace X] [T2Space X]
    (γ : C(I, X)) {B : Set I} (hBclosed : IsClosed B)
    (hloc : ∀ t ∉ B, ∃ V : Set I, IsOpen V ∧ t ∈ V ∧ ∀ s ∈ V, γ s = γ t)
    {S : Set X} {t₀ : I} (ht₀B : t₀ ∈ B) {δ : ℝ}
    (hJB : ∀ s : I, |(s : ℝ) - (t₀ : ℝ)| < δ → s ∈ B → γ s ∈ S)
    {s : I} (hsJ : |(s : ℝ) - (t₀ : ℝ)| < δ) : γ s ∈ S := by
  by_cases hsB : s ∈ B
  · exact hJB s hsJ hsB
  · have hloc_on : ∀ {T : Set I}, (∀ t ∈ T, t ∉ B) → IsPreconnected T →
        ∀ u ∈ T, ∀ v ∈ T, γ u = γ v := fun {T} hTU hTconn u hu v hv ↦ by
      let g : T → X := fun z ↦ γ z.val
      have hg : IsLocallyConstant g := by
        rw [IsLocallyConstant.iff_eventually_eq]
        intro ⟨z, hzT⟩
        obtain ⟨V, hVo, hzV, hVconst⟩ := hloc z (hTU z hzT)
        filter_upwards [(hVo.preimage continuous_subtypeVal).mem_nhds hzV] with w hw
        exact hVconst w.val hw
      have _ : PreconnectedSpace T := isPreconnected_iff_preconnectedSpace.1 hTconn
      exact hg.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ ⟨u, hu⟩)
        (mem_univ ⟨v, hv⟩)
    rcases lt_trichotomy (s : ℝ) (t₀ : ℝ) with hlt | heq | hgt
    · let E : Set ℝ := {x : ℝ | ∃ b : I, (b : ℝ) = x ∧ b ∈ B ∧ (s : ℝ) ≤ (b : ℝ)}
      have hEne : E.Nonempty := ⟨(t₀ : ℝ), t₀, rfl, ht₀B, hlt.le⟩
      have hEbdd : BddBelow E := ⟨(s : ℝ), by rintro x ⟨_, rfl, _, hle⟩; exact hle⟩
      let rVal : ℝ := sInf E
      have hsr : (s : ℝ) ≤ rVal := le_csInf hEne (by rintro x ⟨_, rfl, _, hle⟩; exact hle)
      have hrt₀ : rVal ≤ (t₀ : ℝ) := csInf_le hEbdd ⟨t₀, rfl, ht₀B, hlt.le⟩
      have hrI : rVal ∈ I := ⟨s.property.1.trans hsr, hrt₀.trans t₀.property.2⟩
      let r : I := ⟨rVal, hrI⟩
      have hrB : r ∈ B := by
        rw [← hBclosed.closure_eq, Metric.mem_closure_iff]
        intro ε hε
        obtain ⟨x, ⟨b, rfl, hbB, hsb⟩, hxr⟩ := Real.lt_sInf_add_pos hEne hε
        refine ⟨b, hbB, ?_⟩
        rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
        have hrb : rVal ≤ (b : ℝ) := csInf_le hEbdd ⟨b, rfl, hbB, hsb⟩
        exact ⟨by linarith, by linarith⟩
      have hrJ : |(r : ℝ) - (t₀ : ℝ)| < δ := by
        rw [abs_lt] at hsJ ⊢
        exact ⟨by linarith, by linarith⟩
      have hsrlt : (s : ℝ) < rVal := lt_of_le_of_ne hsr fun h ↦ hsB (by
        have : s = r := Subtype.ext h
        rwa [this])
      let T : Set I := {u : I | (s : ℝ) ≤ (u : ℝ) ∧ (u : ℝ) < rVal}
      have hTU : ∀ u ∈ T, u ∉ B := fun u ⟨hsu, hur⟩ huB ↦ by
        have hle : rVal ≤ (u : ℝ) := csInf_le hEbdd ⟨u, rfl, huB, hsu⟩
        linarith
      have hTconn : IsPreconnected T := by
        have heq : T = Ico s r := by ext u; rfl
        rw [heq]; exact isPreconnected_Ico
      have hconstT : ∀ u ∈ T, γ u = γ s := fun u hu ↦
        hloc_on hTU hTconn u hu s ⟨le_rfl, hsrlt⟩
      have hcl : r ∈ closure T := by
        rw [Metric.mem_closure_iff]
        intro ε hε
        let uVal : ℝ := max (s : ℝ) (rVal - ε / 2)
        have huI : uVal ∈ I :=
          ⟨s.property.1.trans (le_max_left _ _),
            (max_le hsrlt.le (by linarith)).trans hrI.2⟩
        refine ⟨⟨uVal, huI⟩, ⟨le_max_left _ _, max_lt hsrlt (by linarith)⟩, ?_⟩
        rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
        change -ε < rVal - uVal ∧ rVal - uVal < ε
        dsimp only [uVal]
        exact ⟨by linarith [max_le hsrlt.le (show rVal - ε / 2 ≤ rVal by linarith)],
          by linarith [le_max_right (s : ℝ) (rVal - ε / 2)]⟩
      have hsub : T ⊆ γ ⁻¹' {γ s} := fun u hu ↦ hconstT u hu
      have hγr : γ r = γ s :=
        closure_minimal hsub (isClosed_singleton.preimage γ.continuous) hcl
      exact hγr ▸ hJB r hrJ hrB
    · exact (hsB (Subtype.ext heq ▸ ht₀B)).elim
    · let E : Set ℝ := {x : ℝ | ∃ b : I, (b : ℝ) = x ∧ b ∈ B ∧ (b : ℝ) ≤ (s : ℝ)}
      have hEne : E.Nonempty := ⟨(t₀ : ℝ), t₀, rfl, ht₀B, hgt.le⟩
      have hEbdd : BddAbove E := ⟨(s : ℝ), by rintro x ⟨_, rfl, _, hle⟩; exact hle⟩
      let rVal : ℝ := sSup E
      have ht₀r : (t₀ : ℝ) ≤ rVal := le_csSup hEbdd ⟨t₀, rfl, ht₀B, hgt.le⟩
      have hrs : rVal ≤ (s : ℝ) := csSup_le hEne (by rintro x ⟨_, rfl, _, hle⟩; exact hle)
      have hrI : rVal ∈ I := ⟨t₀.property.1.trans ht₀r, hrs.trans s.property.2⟩
      let r : I := ⟨rVal, hrI⟩
      have hrB : r ∈ B := by
        rw [← hBclosed.closure_eq, Metric.mem_closure_iff]
        intro ε hε
        obtain ⟨x, ⟨b, rfl, hbB, hbs⟩, hxr⟩ := Real.add_neg_lt_sSup hEne (neg_lt_zero.2 hε)
        refine ⟨b, hbB, ?_⟩
        rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
        have hbr : (b : ℝ) ≤ rVal := le_csSup hEbdd ⟨b, rfl, hbB, hbs⟩
        exact ⟨by linarith, by linarith⟩
      have hrJ : |(r : ℝ) - (t₀ : ℝ)| < δ := by
        rw [abs_lt] at hsJ ⊢
        exact ⟨by linarith, by linarith⟩
      have hrs_lt : rVal < (s : ℝ) := lt_of_le_of_ne hrs fun h ↦ hsB (by
        have : s = r := Subtype.ext h.symm
        rwa [this])
      let T : Set I := {u : I | rVal < (u : ℝ) ∧ (u : ℝ) ≤ (s : ℝ)}
      have hTU : ∀ u ∈ T, u ∉ B := fun u ⟨hru, hus⟩ huB ↦ by
        have hle : (u : ℝ) ≤ rVal := le_csSup hEbdd ⟨u, rfl, huB, hus⟩
        linarith
      have hTconn : IsPreconnected T := by
        have heq : T = Ioc r s := by ext u; rfl
        rw [heq]; exact isPreconnected_Ioc
      have hconstT : ∀ u ∈ T, γ u = γ s := fun u hu ↦
        hloc_on hTU hTconn u hu s ⟨hrs_lt, le_rfl⟩
      have hcl : r ∈ closure T := by
        rw [Metric.mem_closure_iff]
        intro ε hε
        let uVal : ℝ := min (s : ℝ) (rVal + ε / 2)
        have huI : uVal ∈ I :=
          ⟨hrI.1.trans (le_min hrs_lt.le (by linarith)),
            (min_le_left _ _).trans s.property.2⟩
        refine ⟨⟨uVal, huI⟩, ⟨lt_min hrs_lt (by linarith), min_le_left _ _⟩, ?_⟩
        rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
        change -ε < rVal - uVal ∧ rVal - uVal < ε
        dsimp only [uVal]
        exact ⟨by linarith [min_le_right (s : ℝ) (rVal + ε / 2)],
          by linarith [le_min hrs_lt.le (show rVal ≤ rVal + ε / 2 by linarith)]⟩
      have hsub : T ⊆ γ ⁻¹' {γ s} := fun u hu ↦ hconstT u hu
      have hγr : γ r = γ s :=
        closure_minimal hsub (isClosed_singleton.preimage γ.continuous) hcl
      exact hγr ▸ hJB r hrJ hrB

/-- A Hausdorff space that is a countable union of compact totally-path-disconnected subsets is
itself totally path disconnected (every continuous path into it is constant). -/
theorem totallyPathDisconnectedSpace_of_iUnion_compact {X : Type*} [TopologicalSpace X]
    [T2Space X] {ι : Type*} [Countable ι] (C : ι → Set X)
    (hCcomp : ∀ i, IsCompact (C i))
    (hCtpd : ∀ i, TotallyPathDisconnectedSpace (C i))
    (hCcov : ⋃ i, C i = univ) : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨γ⟩ := hxy
  suffices hconst : ∀ s t : I, γ s = γ t by
    simpa only [γ.source, γ.target] using hconst 0 1
  -- `B` is the closed set of times where `γ` is not locally constant.
  let Uloc : Set I :=
    {t : I | ∃ V : Set I, IsOpen V ∧ t ∈ V ∧ ∀ s ∈ V, γ s = γ t}
  have hUloc_open : IsOpen Uloc := by
    rw [isOpen_iff_mem_nhds]
    rintro t ⟨V, hVo, htV, hVconst⟩
    refine mem_of_superset (hVo.mem_nhds htV) fun s hsV ↦
      ⟨V, hVo, hsV, fun u huV ↦ (hVconst u huV).trans (hVconst s hsV).symm⟩
  let B : Set I := Ulocᶜ
  have hBclosed : IsClosed B := hUloc_open.isClosed_compl
  have hBempty : B = ∅ := by
    by_contra hBne
    obtain ⟨t_init, ht_init⟩ := ne_empty_iff_nonempty.1 hBne
    have _ : Nonempty B := ⟨⟨t_init, ht_init⟩⟩
    have _ : CompleteSpace B := hBclosed.completeSpace_coe
    have _ : BaireSpace B := inferInstance
    let F : ι → Set B := fun i ↦ (Subtype.val : B → I) ⁻¹' (γ ⁻¹' C i)
    have hFclosed : ∀ i, IsClosed (F i) := fun i ↦
      ((hCcomp i).isClosed.preimage γ.continuous).preimage continuous_subtypeVal
    have hFcov : ⋃ i, F i = univ := by
      ext ⟨t, _⟩
      simp only [F, mem_iUnion, mem_preimage, mem_univ, iff_true]
      have hmem : γ t ∈ ⋃ i, C i := hCcov.symm ▸ mem_univ (γ t)
      exact mem_iUnion.1 hmem
    obtain ⟨k, ⟨⟨t₀, ht₀B⟩, ht₀int⟩⟩ := nonempty_interior_of_iUnion_of_closed hFclosed hFcov
    obtain ⟨W, hWo, hWsub⟩ := isOpen_induced_iff.1 (isOpen_interior (s := F k))
    have ht₀W : t₀ ∈ W := by
      change (⟨t₀, ht₀B⟩ : B) ∈ Subtype.val ⁻¹' W
      rw [hWsub]
      exact ht₀int
    obtain ⟨δ, hδpos, hδball⟩ := Metric.isOpen_iff.1 hWo t₀ ht₀W
    let J : Set I := {s : I | |(s : ℝ) - (t₀ : ℝ)| < δ}
    have hJopen : IsOpen J := by
      have heq : J = Metric.ball t₀ δ := by
        ext s; simp only [mem_ofPred_eq, Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, J]
      rw [heq]; exact Metric.isOpen_ball
    have hJB : ∀ s : I, |(s : ℝ) - (t₀ : ℝ)| < δ → s ∈ B → γ s ∈ C k := fun s hsJ hsB ↦ by
      have hsW : s ∈ W := hδball (by simpa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        using hsJ)
      have hsint : (⟨s, hsB⟩ : B) ∈ interior (F k) := by
        rw [← hWsub]
        exact hsW
      have hsFk : (⟨s, hsB⟩ : B) ∈ F k := interior_subset hsint
      exact hsFk
    have hJall : ∀ s ∈ J, γ s ∈ C k := fun s hsJ ↦
      mem_of_locally_constant_off_closed ⟨γ, γ.continuous⟩ hBclosed
        (fun t ht ↦ not_not.1 ht) ht₀B hJB hsJ
    -- Now `γ` maps the open neighbourhood `J` of `t₀` into `C k`, so `γ` is constant on `J`!
    have hconstJ : ∀ s ∈ J, γ s = γ t₀ := fun s hsJ ↦ by
      let seg : I → C k := fun u ↦
        ⟨γ ⟨(1 - (u : ℝ)) * (t₀ : ℝ) + (u : ℝ) * (s : ℝ), by
          have h1 : 0 ≤ 1 - (u : ℝ) := sub_nonneg.2 u.property.2
          have h2 : 0 ≤ (u : ℝ) := u.property.1
          exact ⟨by nlinarith [t₀.property.1, s.property.1],
            by nlinarith [t₀.property.2, s.property.2]⟩⟩,
          hJall _ (by
            change |((1 - (u : ℝ)) * (t₀ : ℝ) + (u : ℝ) * (s : ℝ)) - (t₀ : ℝ)| < δ
            have hcomb : ((1 - (u : ℝ)) * (t₀ : ℝ) + (u : ℝ) * (s : ℝ)) - (t₀ : ℝ) =
                (u : ℝ) * ((s : ℝ) - (t₀ : ℝ)) := by ring
            rw [hcomb, abs_mul, abs_of_nonneg u.property.1]
            have hsJ' : |(s : ℝ) - (t₀ : ℝ)| < δ := hsJ
            calc (u : ℝ) * |(s : ℝ) - (t₀ : ℝ)| ≤ 1 * |(s : ℝ) - (t₀ : ℝ)| :=
                  mul_le_mul_of_nonneg_right u.property.2 (abs_nonneg _)
              _ = |(s : ℝ) - (t₀ : ℝ)| := one_mul _
              _ < δ := hsJ')⟩
      have hseg_cont : Continuous seg :=
        (γ.continuous.comp (Continuous.subtype_mk (by continuity) _)).subtype_mk _
      let p : Path (⟨γ t₀, hJall t₀ (by simp [J, hδpos])⟩ : C k) (⟨γ s, hJall s hsJ⟩ : C k) :=
        { toFun := seg
          continuous_toFun := hseg_cont
          source' := by apply Subtype.ext; simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul,
              add_zero, Subtype.coe_eta, seg]
          target' := by apply Subtype.ext; simp [seg] }
      have heq := (hCtpd k).eq_of_joined _ _ ⟨p⟩
      exact (congrArg Subtype.val heq).symm
    exact ht₀B ⟨J, hJopen, by simp only [mem_ofPred_eq, sub_self, abs_zero, hδpos, J], hconstJ⟩
  -- Since `B = ∅`, `γ` is locally constant on the connected space `I`, hence constant.
  have hloc : IsLocallyConstant γ := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro t
    have htU : t ∈ Uloc := by
      by_contra h
      have : t ∈ B := h
      rw [hBempty] at this
      exact this
    obtain ⟨V, hVo, htV, hVconst⟩ := htU
    filter_upwards [hVo.mem_nhds htV] with s hs
    exact hVconst s hs
  exact fun s t ↦ hloc.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ s) (mem_univ t)

/-! ## 2. Base Pseudo-Arc Constants -/

/-- Shorthand for the pseudo-arc `PseudoArcConstruction.Space`. -/
abbrev PArc : Type := PseudoArcConstruction.Space

/-- Two fixed distinct endpoints of `PArc`. -/
def pArcEnd0 : PArc := (exists_pair_ne PArc).choose

/-- The second fixed endpoint of `PArc`, distinct from `pArcEnd0`. -/
def pArcEnd1 : PArc := (exists_pair_ne PArc).choose_spec.choose

/-- `pArcEnd0 ≠ pArcEnd1`. -/
theorem pArcEnd0_ne_pArcEnd1 : pArcEnd0 ≠ pArcEnd1 :=
  (exists_pair_ne PArc).choose_spec.choose_spec

/-- The distance between the two fixed endpoints of `PArc`. -/
def pArcBaseDist : ℝ := dist pArcEnd0 pArcEnd1

/-- `pArcBaseDist > 0`. -/
theorem pArcBaseDist_pos : 0 < pArcBaseDist :=
  dist_pos.2 pArcEnd0_ne_pArcEnd1

/-- Existence of a scaling bound `C ≥ 1` such that every distance in `PArc` is at most
`C * pArcBaseDist`. -/
theorem exists_pArcScaleBound :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ u v : PArc, dist u v ≤ C * pArcBaseDist := by
  obtain ⟨R, hR⟩ := (isCompact_univ (X := PArc)).isBounded.subset_closedBall pArcEnd0
  let C : ℝ := max 1 (2 * max R 0 / pArcBaseDist)
  refine ⟨C, le_max_left _ _, fun u v ↦ ?_⟩
  have hu : dist u pArcEnd0 ≤ R := hR (mem_univ u)
  have hv : dist v pArcEnd0 ≤ R := hR (mem_univ v)
  have h1 : dist u v ≤ 2 * max R 0 := by
    have htri := dist_triangle_right u v pArcEnd0
    linarith [le_max_left R 0]
  have h2 : 2 * max R 0 / pArcBaseDist ≤ C := le_max_right _ _
  have h3 : 2 * max R 0 ≤ C * pArcBaseDist := (div_le_iff₀ pArcBaseDist_pos).1 h2
  linarith

/-- Fixed constant `C ≥ 1` bounding `diam(PArc) / pArcBaseDist`. -/
def pArcScaleBound : ℝ := Classical.choose exists_pArcScaleBound

/-- `1 ≤ pArcScaleBound`. -/
theorem one_le_pArcScaleBound : 1 ≤ pArcScaleBound :=
  (Classical.choose_spec exists_pArcScaleBound).1

/-- Every pair of points in `PArc` has distance at most `pArcScaleBound * pArcBaseDist`. -/
theorem dist_le_pArcScaleBound (u v : PArc) : dist u v ≤ pArcScaleBound * pArcBaseDist :=
  (Classical.choose_spec exists_pArcScaleBound).2 u v

/-- The interior points of `PArc` distinct from the two endpoints `pArcEnd0` and `pArcEnd1`. -/
abbrev PArcInt : Type := {z : PArc // z ≠ pArcEnd0 ∧ z ≠ pArcEnd1}

/-! ## 3. Two-Point Isometric Metric Gluing of a Scaled Pseudo-Arc -/

/-- The underlying type obtained by gluing a copy of `PArc` onto a metric space `A` along two
points `x, y : A`. -/
inductive Glue (A : Type) : Type where
  /-- A point of the base space `A`. -/
  | base (a : A)
  /-- An interior point of the newly attached copy of `PArc`. -/
  | arc (z : PArcInt)

namespace Glue

variable {A : Type} [MetricSpace A]

/-- Rescaled distance on `PArc` matching `dist x y` on `(pArcEnd0, pArcEnd1)`. -/
def scaledDist (x y : A) (u v : PArc) : ℝ :=
  (dist x y / pArcBaseDist) * dist u v

theorem scaledDist_self (x y : A) (u : PArc) : scaledDist x y u u = 0 := by
  simp only [scaledDist, dist_self, mul_zero]

theorem scaledDist_comm (x y : A) (u v : PArc) : scaledDist x y u v = scaledDist x y v u := by
  simp only [scaledDist, dist_comm]

theorem scaledDist_nonneg (x y : A) (u v : PArc) : 0 ≤ scaledDist x y u v :=
  mul_nonneg (div_nonneg dist_nonneg pArcBaseDist_pos.le) dist_nonneg

theorem scaledDist_triangle (x y : A) (u v w : PArc) :
    scaledDist x y u w ≤ scaledDist x y u v + scaledDist x y v w := by
  unfold scaledDist
  rw [← mul_add]
  exact mul_le_mul_of_nonneg_left (dist_triangle u v w)
    (div_nonneg dist_nonneg pArcBaseDist_pos.le)

theorem scaledDist_ends (x y : A) : scaledDist x y pArcEnd0 pArcEnd1 = dist x y := by
  unfold scaledDist pArcBaseDist
  exact div_mul_cancel₀ _ pArcBaseDist_pos.ne'

/-- The metric on `Glue A` glued at `x ≠ y`. -/
def glueDist (x y : A) : Glue A → Glue A → ℝ
  | base a, base b => dist a b
  | base a, arc z =>
      min (dist a x + scaledDist x y pArcEnd0 z.val) (dist a y + scaledDist x y pArcEnd1 z.val)
  | arc z, base a =>
      min (dist a x + scaledDist x y pArcEnd0 z.val) (dist a y + scaledDist x y pArcEnd1 z.val)
  | arc z, arc w => scaledDist x y z.val w.val

theorem glueDist_self (x y : A) : ∀ u : Glue A, glueDist x y u u = 0
  | base a => dist_self a
  | arc z => scaledDist_self x y z.val

theorem glueDist_comm (x y : A) : ∀ u v : Glue A, glueDist x y u v = glueDist x y v u
  | base a, base b => dist_comm a b
  | base _, arc _ => rfl
  | arc _, base _ => rfl
  | arc z, arc w => scaledDist_comm x y z.val w.val

theorem glueDist_triangle (x y : A) :
    ∀ u v w : Glue A, glueDist x y u w ≤ glueDist x y u v + glueDist x y v w
  | base a, base b, base c => dist_triangle a b c
  | base a, base b, arc z => by
      simp only [glueDist]
      rw [add_min]
      exact min_le_min (by linarith [dist_triangle a b x]) (by linarith [dist_triangle a b y])
  | arc z, base b, base a => by
      simp only [glueDist]
      rw [min_add]
      exact min_le_min (by linarith [dist_triangle a b x, dist_comm b a])
        (by linarith [dist_triangle a b y, dist_comm b a])
  | base a, arc z, base b => by
      simp only [glueDist]
      rcases min_cases (dist a x + scaledDist x y pArcEnd0 z.val)
          (dist a y + scaledDist x y pArcEnd1 z.val) with ⟨h1, _⟩ | ⟨h1, _⟩ <;>
        rcases min_cases (dist b x + scaledDist x y pArcEnd0 z.val)
          (dist b y + scaledDist x y pArcEnd1 z.val) with ⟨h2, _⟩ | ⟨h2, _⟩
      · rw [h1, h2]
        linarith [dist_triangle a x b, dist_comm x b, scaledDist_nonneg x y pArcEnd0 z.val]
      · rw [h1, h2]
        have htri := scaledDist_triangle x y pArcEnd0 z.val pArcEnd1
        rw [scaledDist_ends, scaledDist_comm x y z.val pArcEnd1] at htri
        linarith [dist_triangle a x y, dist_triangle a y b, dist_comm y b]
      · rw [h1, h2]
        have htri := scaledDist_triangle x y pArcEnd0 z.val pArcEnd1
        rw [scaledDist_ends, scaledDist_comm x y z.val pArcEnd1] at htri
        linarith [dist_triangle a y x, dist_triangle a x b, dist_comm x y, dist_comm x b]
      · rw [h1, h2]
        linarith [dist_triangle a y b, dist_comm y b, scaledDist_nonneg x y pArcEnd1 z.val]
  | base a, arc z, arc w => by
      simp only [glueDist]
      rw [min_add]
      exact min_le_min (by linarith [scaledDist_triangle x y pArcEnd0 z.val w.val])
        (by linarith [scaledDist_triangle x y pArcEnd1 z.val w.val])
  | arc w, arc z, base a => by
      simp only [glueDist]
      rw [add_min]
      exact min_le_min
        (by linarith [scaledDist_triangle x y pArcEnd0 z.val w.val,
          scaledDist_comm x y w.val z.val])
        (by linarith [scaledDist_triangle x y pArcEnd1 z.val w.val,
          scaledDist_comm x y w.val z.val])
  | arc z, base a, arc w => by
      simp only [glueDist]
      rcases min_cases (dist a x + scaledDist x y pArcEnd0 z.val)
          (dist a y + scaledDist x y pArcEnd1 z.val) with ⟨h1, _⟩ | ⟨h1, _⟩ <;>
        rcases min_cases (dist a x + scaledDist x y pArcEnd0 w.val)
          (dist a y + scaledDist x y pArcEnd1 w.val) with ⟨h2, _⟩ | ⟨h2, _⟩
      · rw [h1, h2]
        have htri := scaledDist_triangle x y z.val pArcEnd0 w.val
        rw [scaledDist_comm x y z.val pArcEnd0] at htri
        linarith [dist_nonneg (x := a) (y := x)]
      · rw [h1, h2]
        have h1' := scaledDist_triangle x y z.val pArcEnd0 pArcEnd1
        have h2' := scaledDist_triangle x y z.val pArcEnd1 w.val
        rw [scaledDist_ends, scaledDist_comm x y z.val pArcEnd0] at h1'
        linarith [dist_triangle x a y, dist_comm x a]
      · rw [h1, h2]
        have h1' := scaledDist_triangle x y z.val pArcEnd1 pArcEnd0
        have h2' := scaledDist_triangle x y z.val pArcEnd0 w.val
        rw [scaledDist_comm x y pArcEnd1 pArcEnd0, scaledDist_ends,
          scaledDist_comm x y z.val pArcEnd1] at h1'
        linarith [dist_triangle x a y, dist_comm x a]
      · rw [h1, h2]
        have htri := scaledDist_triangle x y z.val pArcEnd1 w.val
        rw [scaledDist_comm x y z.val pArcEnd1] at htri
        linarith [dist_nonneg (x := a) (y := y)]
  | arc z, arc w, arc u => scaledDist_triangle x y z.val w.val u.val

theorem eq_of_glueDist_eq_zero {x y : A} (hxy : x ≠ y) :
    ∀ {u v : Glue A}, glueDist x y u v = 0 → u = v
  | base a, base b, h => congrArg base (eq_of_dist_eq_zero h)
  | base a, arc z, h => by
      have hpos : 0 < dist x y / pArcBaseDist := div_pos (dist_pos.2 hxy) pArcBaseDist_pos
      have h1 : 0 < dist a x + scaledDist x y pArcEnd0 z.val :=
        add_pos_of_nonneg_of_pos dist_nonneg
          (mul_pos hpos (dist_pos.2 z.property.1.symm))
      have h2 : 0 < dist a y + scaledDist x y pArcEnd1 z.val :=
        add_pos_of_nonneg_of_pos dist_nonneg
          (mul_pos hpos (dist_pos.2 z.property.2.symm))
      exact absurd h (ne_of_gt (lt_min h1 h2))
  | arc z, base a, h => by
      have hpos : 0 < dist x y / pArcBaseDist := div_pos (dist_pos.2 hxy) pArcBaseDist_pos
      have h1 : 0 < dist a x + scaledDist x y pArcEnd0 z.val :=
        add_pos_of_nonneg_of_pos dist_nonneg
          (mul_pos hpos (dist_pos.2 z.property.1.symm))
      have h2 : 0 < dist a y + scaledDist x y pArcEnd1 z.val :=
        add_pos_of_nonneg_of_pos dist_nonneg
          (mul_pos hpos (dist_pos.2 z.property.2.symm))
      exact absurd h (ne_of_gt (lt_min h1 h2))
  | arc z, arc w, h => by
      have hpos : 0 < dist x y / pArcBaseDist := div_pos (dist_pos.2 hxy) pArcBaseDist_pos
      have h0 : dist z.val w.val = 0 := (mul_eq_zero.1 h).resolve_left hpos.ne'
      exact congrArg arc (Subtype.ext (eq_of_dist_eq_zero h0))

/-- The `MetricSpace` structure on `Glue A` for `x ≠ y`. -/
@[reducible]
def metricSpace {x y : A} (hxy : x ≠ y) : MetricSpace (Glue A) where
  dist := glueDist x y
  dist_self := glueDist_self x y
  dist_comm := glueDist_comm x y
  dist_triangle := glueDist_triangle x y
  eq_of_dist_eq_zero := eq_of_glueDist_eq_zero hxy

/-- The canonical map from `PArc` into `Glue A` sending `pArcEnd0 ↦ base x` and
`pArcEnd1 ↦ base y`. -/
def embedArc (x y : A) (u : PArc) : Glue A :=
  if h0 : u = pArcEnd0 then base x
  else if h1 : u = pArcEnd1 then base y
  else arc ⟨u, h0, h1⟩

/-- `embedArc` is an exact similitude with scale factor `dist x y / pArcBaseDist`. -/
theorem dist_embedArc {x y : A} (hxy : x ≠ y) (u v : PArc) :
    @dist (Glue A) (metricSpace hxy).toDist (embedArc x y u) (embedArc x y v) =
      scaledDist x y u v := by
  change glueDist x y (embedArc x y u) (embedArc x y v) = scaledDist x y u v
  unfold embedArc
  by_cases hu0 : u = pArcEnd0
  · subst hu0
    simp only [↓reduceDIte]
    by_cases hv0 : v = pArcEnd0
    · subst hv0; simp only [glueDist, ↓reduceDIte, dist_self, scaledDist_self]
    · by_cases hv1 : v = pArcEnd1
      · subst hv1
        have hne : pArcEnd1 ≠ pArcEnd0 := pArcEnd0_ne_pArcEnd1.symm
        simp only [hne, ↓reduceDIte, glueDist]
        exact (scaledDist_ends x y).symm
      · simp only [hv0, hv1, ↓reduceDIte, glueDist, dist_self, zero_add]
        apply min_eq_left
        have htri := scaledDist_triangle x y pArcEnd0 pArcEnd1 v
        rwa [scaledDist_ends] at htri
  · by_cases hu1 : u = pArcEnd1
    · subst hu1
      simp only [hu0, ↓reduceDIte]
      by_cases hv0 : v = pArcEnd0
      · subst hv0
        simp only [↓reduceDIte, glueDist, dist_comm y x]
        rw [scaledDist_comm, scaledDist_ends]
      · by_cases hv1 : v = pArcEnd1
        · subst hv1; simp only [glueDist, hu0, ↓reduceDIte, dist_self, scaledDist_self]
        · simp only [hv0, hv1, ↓reduceDIte, glueDist, dist_self, zero_add]
          apply min_eq_right
          have htri := scaledDist_triangle x y pArcEnd1 pArcEnd0 v
          rw [scaledDist_comm x y pArcEnd1 pArcEnd0, scaledDist_ends] at htri
          rwa [dist_comm y x]
    · simp only [hu0, hu1, ↓reduceDIte]
      by_cases hv0 : v = pArcEnd0
      · subst hv0
        simp only [↓reduceDIte, glueDist, dist_self, zero_add]
        rw [scaledDist_comm]
        apply min_eq_left
        have htri := scaledDist_triangle x y pArcEnd0 pArcEnd1 u
        rwa [scaledDist_ends, scaledDist_comm x y pArcEnd0 u] at htri
      · by_cases hv1 : v = pArcEnd1
        · subst hv1
          simp only [hv0, ↓reduceDIte, glueDist, dist_self, zero_add]
          rw [scaledDist_comm x y u pArcEnd1]
          apply min_eq_right
          have htri := scaledDist_triangle x y pArcEnd1 pArcEnd0 u
          rw [scaledDist_comm x y pArcEnd1 pArcEnd0, scaledDist_ends] at htri
          rwa [dist_comm y x]
        · simp only [hv0, hv1, ↓reduceDIte, glueDist]

/-- `embedArc` is continuous (in fact Lipschitz) with respect to `metricSpace hxy`. -/
theorem continuous_embedArc {x y : A} (hxy : x ≠ y) :
    @Continuous PArc (Glue A) _ (metricSpace hxy).toUniformSpace.toTopologicalSpace
      (embedArc x y) := by
  let _ : MetricSpace (Glue A) := metricSpace hxy
  rw [Metric.continuous_iff]
  intro u ε hε
  let lam : ℝ := dist x y / pArcBaseDist
  have hlam : 0 < lam := div_pos (dist_pos.2 hxy) pArcBaseDist_pos
  refine ⟨ε / lam, div_pos hε hlam, fun v hv ↦ ?_⟩
  rw [dist_embedArc hxy v u]
  exact (lt_div_iff₀' hlam).1 hv

/-- `embedArc` is a topological embedding into `Glue A`. -/
theorem isEmbedding_embedArc {x y : A} (hxy : x ≠ y) :
    @IsEmbedding PArc (Glue A) _ (metricSpace hxy).toUniformSpace.toTopologicalSpace
      (embedArc x y) := by
  let _ : MetricSpace (Glue A) := metricSpace hxy
  have hinj : Injective (embedArc x y) := fun u v huv ↦ by
    have h0 : dist (embedArc x y u) (embedArc x y v) = 0 := huv ▸ dist_self _
    rw [dist_embedArc hxy u v] at h0
    have hlam : 0 < dist x y / pArcBaseDist := div_pos (dist_pos.2 hxy) pArcBaseDist_pos
    exact eq_of_dist_eq_zero ((mul_eq_zero.1 h0).resolve_left hlam.ne')
  exact (continuous_embedArc hxy).isClosedEmbedding hinj |>.isEmbedding

/-- `base : A → Glue A` is an isometry. -/
theorem isometry_base {x y : A} (hxy : x ≠ y) :
    @Isometry A (Glue A) _ (metricSpace hxy).toPseudoEMetricSpace base := by
  let _ : MetricSpace (Glue A) := metricSpace hxy
  exact Isometry.of_dist_eq fun _ _ ↦ rfl

end Glue

/-! ## 4. Compact Connected Metric Spaces Covered by Finitely Many Arc-Free Compact Pieces -/

/-- A compact connected metric space together with a finite cover by compact
totally-path-disconnected subsets. -/
structure CompactArcFree where
  /-- Underlying type. -/
  Carrier : Type
  /-- Metric structure. -/
  metric : MetricSpace Carrier
  /-- Compactness. -/
  compact : @CompactSpace Carrier metric.toUniformSpace.toTopologicalSpace
  /-- Connectedness. -/
  connected : @ConnectedSpace Carrier metric.toUniformSpace.toTopologicalSpace
  /-- Finite list of compact totally-path-disconnected pieces covering `Carrier`. -/
  pieces : List (Set Carrier)
  /-- Each piece is compact. -/
  pieces_compact : ∀ s ∈ pieces, @IsCompact Carrier metric.toUniformSpace.toTopologicalSpace s
  /-- Each piece is totally path disconnected. -/
  pieces_tpd : ∀ s ∈ pieces,
    @TotallyPathDisconnectedSpace s
      (@instTopologicalSpaceSubtype Carrier (· ∈ s) metric.toUniformSpace.toTopologicalSpace)
  /-- The pieces cover `Carrier`. -/
  pieces_cover : ∀ x : Carrier, ∃ s ∈ pieces, x ∈ s

/-- An embedding preserves `TotallyPathDisconnectedSpace` on its image. -/
private theorem totallyPathDisconnectedSpace_image_of_isEmbedding {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsEmbedding f)
    {s : Set X} (hs : TotallyPathDisconnectedSpace s) :
    TotallyPathDisconnectedSpace (f '' s : Set Y) := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨γ⟩ := hab
  obtain ⟨x₀, hx₀s, hx₀⟩ := a.property
  obtain ⟨x₁, hx₁s, hx₁⟩ := b.property
  have hlift : ∀ t : I, ∃ x ∈ s, f x = (γ t).val := fun t ↦ (γ t).property
  choose g hgs hgf using hlift
  have hgcont : Continuous (fun t ↦ (⟨g t, hgs t⟩ : s)) := by
    refine Continuous.subtype_mk ?_ _
    rw [hf.continuous_iff]
    have heq : f ∘ g = fun t ↦ (γ t).val := funext hgf
    rw [heq]
    exact continuous_subtypeVal.comp γ.continuous
  let p : Path (⟨g 0, hgs 0⟩ : s) (⟨g 1, hgs 1⟩ : s) :=
    { toFun := fun t ↦ ⟨g t, hgs t⟩
      continuous_toFun := hgcont
      source' := rfl
      target' := rfl }
  have heq := hs.eq_of_joined _ _ ⟨p⟩
  have hval : g 0 = g 1 := congrArg Subtype.val heq
  apply Subtype.ext
  have h0 : f (g 0) = a.val := (hgf 0).trans (congrArg Subtype.val γ.source)
  have h1 : f (g 1) = b.val := (hgf 1).trans (congrArg Subtype.val γ.target)
  rw [← h0, ← h1, hval]

/-- Attach a single scaled copy of `PArc` between `x ≠ y` in a `CompactArcFree` space. -/
def attachOne (S : CompactArcFree) (x y : S.Carrier) (hxy : x ≠ y) : CompactArcFree :=
  let _ : MetricSpace S.Carrier := S.metric
  let _ : CompactSpace S.Carrier := S.compact
  let _ : ConnectedSpace S.Carrier := S.connected
  let m' : MetricSpace (Glue S.Carrier) := Glue.metricSpace hxy
  let _ : MetricSpace (Glue S.Carrier) := m'
  have hbase_iso : Isometry (Glue.base : S.Carrier → Glue S.Carrier) := Glue.isometry_base hxy
  have harc_emb : IsEmbedding (Glue.embedArc x y) := Glue.isEmbedding_embedArc hxy
  have hbase_comp : IsCompact (range (Glue.base : S.Carrier → Glue S.Carrier)) :=
    isCompact_range hbase_iso.continuous
  have harc_comp : IsCompact (range (Glue.embedArc x y)) :=
    isCompact_range harc_emb.continuous
  have huniv : (univ : Set (Glue S.Carrier)) =
      range Glue.base ∪ range (Glue.embedArc x y) := by
    ext z
    simp only [mem_univ, mem_union, mem_range, true_iff]
    cases z with
    | base a => exact Or.inl ⟨a, rfl⟩
    | arc w => exact Or.inr ⟨w.val, by simp [Glue.embedArc, w.property.1, w.property.2]⟩
  have hcomp' : CompactSpace (Glue S.Carrier) :=
    ⟨huniv.symm ▸ hbase_comp.union harc_comp⟩
  have hconn' : ConnectedSpace (Glue S.Carrier) := by
    have h1 : IsConnected (range (Glue.base : S.Carrier → Glue S.Carrier)) :=
      isConnected_range hbase_iso.continuous
    have h2 : IsConnected (range (Glue.embedArc x y)) :=
      isConnected_range harc_emb.continuous
    have hinter : (range (Glue.base : S.Carrier → Glue S.Carrier) ∩
        range (Glue.embedArc x y)).Nonempty :=
      ⟨Glue.base x, ⟨x, rfl⟩, ⟨pArcEnd0, by simp only [Glue.embedArc, ↓reduceDIte]⟩⟩
    have hun : IsConnected (univ : Set (Glue S.Carrier)) :=
      huniv.symm ▸ ⟨h1.nonempty.mono subset_union_left,
        h1.isPreconnected.union' hinter h2.isPreconnected⟩
    exact connectedSpace_iff_univ.2 hun
  { Carrier := Glue S.Carrier
    metric := m'
    compact := hcomp'
    connected := hconn'
    pieces := range (Glue.embedArc x y) :: S.pieces.map (fun s ↦ Glue.base '' s)
    pieces_compact := by
      intro t ht
      rcases List.mem_cons.1 ht with rfl | ht'
      · exact harc_comp
      · obtain ⟨s, hs, rfl⟩ := List.mem_map.1 ht'
        exact (S.pieces_compact s hs).image hbase_iso.continuous
    pieces_tpd := by
      intro t ht
      rcases List.mem_cons.1 ht with rfl | ht'
      · have hrange : range (Glue.embedArc x y) = Glue.embedArc x y '' univ := image_univ.symm
        rw [hrange]
        have htpd_univ : TotallyPathDisconnectedSpace (univ : Set PArc) := by
          refine ⟨fun a b hab ↦ ?_⟩
          obtain ⟨γ⟩ := hab
          let p : Path a.val b.val :=
            { toFun := fun t ↦ (γ t).val
              continuous_toFun := continuous_subtypeVal.comp γ.continuous
              source' := congrArg Subtype.val γ.source
              target' := congrArg Subtype.val γ.target }
          exact Subtype.ext (PseudoArcConstruction.totallyPathDisconnectedSpace.eq_of_joined _ _
            ⟨p⟩)
        exact totallyPathDisconnectedSpace_image_of_isEmbedding harc_emb htpd_univ
      · obtain ⟨s, hs, rfl⟩ := List.mem_map.1 ht'
        exact totallyPathDisconnectedSpace_image_of_isEmbedding hbase_iso.isEmbedding
          (S.pieces_tpd s hs)
    pieces_cover := fun z ↦ by
      cases z with
      | base a =>
        obtain ⟨s, hs, has⟩ := S.pieces_cover a
        exact ⟨Glue.base '' s, List.mem_cons_of_mem _ (List.mem_map.2 ⟨s, hs, rfl⟩),
          mem_image_of_mem _ has⟩
      | arc w =>
        exact ⟨range (Glue.embedArc x y), List.mem_cons_self,
          ⟨w.val, by simp [Glue.embedArc, w.property.1, w.property.2]⟩⟩ }

/-- Bundled result of attaching scaled copies of `PArc` along a finite list of pairs. -/
structure AttachResult (S : CompactArcFree) (pairs : List (S.Carrier × S.Carrier)) where
  /-- The enlarged compact connected space. -/
  target : CompactArcFree
  /-- The isometric inclusion from `S` into `target`. -/
  emb : S.Carrier → target.Carrier
  /-- `emb` is an isometry. -/
  isometry_emb :
    @Isometry S.Carrier target.Carrier S.metric.toPseudoEMetricSpace
      target.metric.toPseudoEMetricSpace emb
  /-- Every listed pair `(x, y)` is joined in `target` by a connected subset within
  `pArcScaleBound * dist x y` of `emb x`. -/
  joined_pairs : ∀ p ∈ pairs,
    ∃ M : Set target.Carrier,
      @IsConnected target.Carrier target.metric.toUniformSpace.toTopologicalSpace M ∧
      emb p.1 ∈ M ∧ emb p.2 ∈ M ∧
      ∀ w ∈ M,
        @dist target.Carrier target.metric.toDist w (emb p.1) ≤
          pArcScaleBound * @dist S.Carrier S.metric.toDist p.1 p.2

/-- Iteratively attach scaled copies of `PArc` along every pair in `pairs`. -/
def attachList (S : CompactArcFree) :
    (pairs : List (S.Carrier × S.Carrier)) → AttachResult S pairs
  | [] =>
    let _ : MetricSpace S.Carrier := S.metric
    { target := S
      emb := id
      isometry_emb := isometry_id
      joined_pairs := fun _ hp ↦ (List.not_mem_nil hp).elim }
  | (x, y) :: rest =>
    let prev := attachList S rest
    let _ : MetricSpace S.Carrier := S.metric
    let _ : MetricSpace prev.target.Carrier := prev.target.metric
    let _ : CompactSpace prev.target.Carrier := prev.target.compact
    let _ : ConnectedSpace prev.target.Carrier := prev.target.connected
    let _ : Decidable (x = y) := Classical.propDecidable _
    if hxy : x = y then
      { target := prev.target
        emb := prev.emb
        isometry_emb := prev.isometry_emb
        joined_pairs := fun p hp ↦ by
          rcases List.mem_cons.1 hp with rfl | hrest
          · subst hxy
            exact ⟨{prev.emb x}, isConnected_singleton, rfl, rfl, fun w hw ↦ by
              rw [mem_singleton_iff.1 hw, dist_self, dist_self, mul_zero]⟩
          · exact prev.joined_pairs p hrest }
    else
      have hne : prev.emb x ≠ prev.emb y := fun h ↦ hxy (prev.isometry_emb.injective h)
      let _ : MetricSpace (Glue prev.target.Carrier) := Glue.metricSpace hne
      let T : CompactArcFree := attachOne prev.target (prev.emb x) (prev.emb y) hne
      have hbase_iso : Isometry (Glue.base : prev.target.Carrier → Glue prev.target.Carrier) :=
        Glue.isometry_base hne
      { target := T
        emb := Glue.base ∘ prev.emb
        isometry_emb := hbase_iso.comp prev.isometry_emb
        joined_pairs := fun p hp ↦ by
          rcases List.mem_cons.1 hp with rfl | hrest
          · let M : Set (Glue prev.target.Carrier) :=
              range (Glue.embedArc (prev.emb x) (prev.emb y))
            have harc_cont : Continuous (Glue.embedArc (prev.emb x) (prev.emb y)) :=
              Glue.continuous_embedArc hne
            have hMconn : IsConnected M := isConnected_range harc_cont
            refine ⟨M, hMconn, ⟨pArcEnd0, by simp only [Glue.embedArc, ↓reduceDIte]; rfl⟩,
              ⟨pArcEnd1, by simp [Glue.embedArc, pArcEnd0_ne_pArcEnd1.symm]; rfl⟩, ?_⟩
            rintro _ ⟨u, rfl⟩
            change dist (Glue.embedArc (prev.emb x) (prev.emb y) u) (Glue.base (prev.emb x)) ≤
              pArcScaleBound * dist x y
            have hx0 : Glue.base (prev.emb x) = Glue.embedArc (prev.emb x) (prev.emb y) pArcEnd0 :=
              by simp only [Glue.embedArc, ↓reduceDIte]
            rw [hx0, Glue.dist_embedArc hne u pArcEnd0]
            unfold Glue.scaledDist
            have hdist : dist (prev.emb x) (prev.emb y) = dist x y :=
              prev.isometry_emb.dist_eq x y
            rw [hdist]
            have hle := dist_le_pArcScaleBound u pArcEnd0
            have hmul : (dist x y / pArcBaseDist) * dist u pArcEnd0 ≤
                (dist x y / pArcBaseDist) * (pArcScaleBound * pArcBaseDist) :=
              mul_le_mul_of_nonneg_left hle (div_nonneg dist_nonneg pArcBaseDist_pos.le)
            have hsimp : (dist x y / pArcBaseDist) * (pArcScaleBound * pArcBaseDist) =
                pArcScaleBound * dist x y := by
              field_simp [pArcBaseDist_pos.ne']
            linarith
          · obtain ⟨M, hMconn, hxM, hyM, hMdist⟩ := prev.joined_pairs p hrest
            have hMimg : IsConnected
                ((Glue.base : prev.target.Carrier → Glue prev.target.Carrier) '' M) :=
              hMconn.image _ hbase_iso.continuous.continuousOn
            refine ⟨(Glue.base : prev.target.Carrier → Glue prev.target.Carrier) '' M, hMimg,
              mem_image_of_mem _ hxM, mem_image_of_mem _ hyM, ?_⟩
            rintro _ ⟨w, hwM, rfl⟩
            change dist (Glue.base w) (Glue.base (prev.emb p.1)) ≤ pArcScaleBound * dist p.1 p.2
            have hdeq : dist (Glue.base w) (Glue.base (prev.emb p.1)) = dist w (prev.emb p.1) :=
              hbase_iso.dist_eq w (prev.emb p.1)
            rw [hdeq]
            exact hMdist w hwM }

/-! ## 5. Inductive Sequence of Compact Metric Stages and Finite Nets -/

/-- Every compact metric space admits a finite `ε`-net for any `ε > 0`. -/
theorem exists_finite_net {X : Type*} [MetricSpace X] [CompactSpace X] {ε : ℝ} (hε : 0 < ε) :
    ∃ F : Finset X, ∀ x : X, ∃ y ∈ F, dist x y < ε := by
  classical
  have hcov : (univ : Set X) ⊆ ⋃ y : X, Metric.ball y ε := fun x _ ↦
    mem_iUnion.2 ⟨x, Metric.mem_ball_self hε⟩
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover (fun y : X ↦ Metric.ball y ε)
    (fun _ ↦ Metric.isOpen_ball) hcov
  refine ⟨F, fun x ↦ ?_⟩
  obtain ⟨y, hyF, hxy⟩ := mem_iUnion₂.1 (hF (mem_univ x))
  exact ⟨y, hyF, Metric.mem_ball.1 hxy⟩

/-- State at stage `n` of the iterated pseudo-arc construction: a `CompactArcFree` space together
with a finite `1 / 2 ^ n`-net. -/
structure StageState (n : ℕ) where
  /-- The stage space `K_n`. -/
  space : CompactArcFree
  /-- A finite `1 / 2 ^ n`-net in `K_n`. -/
  net : Finset space.Carrier
  /-- Every point of `K_n` is within `1 / 2 ^ n` of `net`. -/
  net_dense : ∀ x : space.Carrier,
    ∃ y ∈ net, @dist space.Carrier space.metric.toDist x y < 1 / (2 : ℝ) ^ n

/-- Stage 0: the base pseudo-arc `PArc`. -/
def stage0 : StageState 0 :=
  let S₀ : CompactArcFree :=
    { Carrier := PArc
      metric := inferInstance
      compact := inferInstance
      connected := inferInstance
      pieces := [univ]
      pieces_compact := fun _ h ↦ by
        rw [List.mem_singleton.1 h]; exact isCompact_univ
      pieces_tpd := fun s h ↦ by
        obtain rfl : s = univ := List.mem_singleton.1 h
        refine ⟨fun a b hab ↦ ?_⟩
        obtain ⟨γ⟩ := hab
        let p : Path a.val b.val :=
          { toFun := fun t ↦ (γ t).val
            continuous_toFun := continuous_subtypeVal.comp γ.continuous
            source' := congrArg Subtype.val γ.source
            target' := congrArg Subtype.val γ.target }
        exact Subtype.ext (PseudoArcConstruction.totallyPathDisconnectedSpace.eq_of_joined _ _
          ⟨p⟩)
      pieces_cover := fun _ ↦ ⟨univ, List.mem_singleton_self _, mem_univ _⟩ }
  let hnet := exists_finite_net (X := PArc) (ε := 1 / (2 : ℝ) ^ (0 : ℕ)) (by norm_num)
  { space := S₀
    net := Classical.choose hnet
    net_dense := Classical.choose_spec hnet }

/-- The list of all pairs `(u, v)` from a finite net. -/
def allPairs {α : Type} (F : Finset α) : List (α × α) :=
  F.toList.flatMap fun u ↦ F.toList.map fun v ↦ (u, v)

theorem mem_allPairs {α : Type} {F : Finset α} {u v : α} (hu : u ∈ F) (hv : v ∈ F) :
    (u, v) ∈ allPairs F :=
  List.mem_flatMap.2 ⟨u, Finset.mem_toList.2 hu,
    List.mem_map.2 ⟨v, Finset.mem_toList.2 hv, rfl⟩⟩

/-- Inductive transition from stage `n` to stage `n + 1`. -/
def nextStage {n : ℕ} (st : StageState n) :
    Σ' (st' : StageState (n + 1))
       (emb : st.space.Carrier → st'.space.Carrier),
      @Isometry st.space.Carrier st'.space.Carrier
        st.space.metric.toPseudoEMetricSpace st'.space.metric.toPseudoEMetricSpace emb ∧
      (∀ u ∈ st.net, emb u ∈ st'.net) ∧
      (∀ u ∈ st.net, ∀ v ∈ st.net,
        ∃ M : Set st'.space.Carrier,
          @IsConnected st'.space.Carrier st'.space.metric.toUniformSpace.toTopologicalSpace M ∧
          emb u ∈ M ∧ emb v ∈ M ∧
          ∀ w ∈ M,
            @dist st'.space.Carrier st'.space.metric.toDist w (emb u) ≤
              pArcScaleBound * @dist st.space.Carrier st.space.metric.toDist u v) := by
  classical
  let res := attachList st.space (allPairs st.net)
  let _ : MetricSpace res.target.Carrier := res.target.metric
  let _ : CompactSpace res.target.Carrier := res.target.compact
  let hnet := exists_finite_net (X := res.target.Carrier)
    (ε := 1 / (2 : ℝ) ^ (n + 1)) (by positivity)
  let rawNet : Finset res.target.Carrier := Classical.choose hnet
  have hraw := Classical.choose_spec hnet
  let newNet : Finset res.target.Carrier := rawNet ∪ st.net.image res.emb
  refine ⟨{ space := res.target
            net := newNet
            net_dense := fun x ↦ by
              obtain ⟨y, hy, hxy⟩ := hraw x
              exact ⟨y, Finset.mem_union_left _ hy, hxy⟩ },
    res.emb, res.isometry_emb,
    fun u hu ↦ Finset.mem_union_right _ (Finset.mem_image_of_mem res.emb hu),
    fun u hu v hv ↦ res.joined_pairs (u, v) (mem_allPairs hu hv)⟩

/-- The sequence of stages `stage n`. -/
def stage : ∀ n : ℕ, StageState n
  | 0 => stage0
  | n + 1 => (nextStage (stage n)).1

/-- The one-step isometric embedding `K_n → K_{n+1}`. -/
def stepEmb (n : ℕ) : (stage n).space.Carrier → (stage (n + 1)).space.Carrier :=
  (nextStage (stage n)).2.1

/-- Metric instance on each stage carrier. -/
instance instStageMetric (n : ℕ) : MetricSpace (stage n).space.Carrier :=
  (stage n).space.metric

/-- `stepEmb n` is an isometry. -/
theorem isometry_stepEmb (n : ℕ) : Isometry (stepEmb n) :=
  (nextStage (stage n)).2.2.1

/-- `stepEmb n` maps `(stage n).net` into `(stage (n + 1)).net`. -/
theorem stepEmb_mem_net (n : ℕ) {u : (stage n).space.Carrier} (hu : u ∈ (stage n).net) :
    stepEmb n u ∈ (stage (n + 1)).net :=
  (nextStage (stage n)).2.2.2.1 u hu

/-- Any two points of `(stage n).net` are joined in `stage (n + 1)` by a connected set of bounded
radius. -/
theorem exists_connected_step (n : ℕ) {u v : (stage n).space.Carrier}
    (hu : u ∈ (stage n).net) (hv : v ∈ (stage n).net) :
    ∃ M : Set (stage (n + 1)).space.Carrier,
      @IsConnected (stage (n + 1)).space.Carrier
        (stage (n + 1)).space.metric.toUniformSpace.toTopologicalSpace M ∧
      stepEmb n u ∈ M ∧ stepEmb n v ∈ M ∧
      ∀ w ∈ M,
        @dist (stage (n + 1)).space.Carrier (stage (n + 1)).space.metric.toDist w (stepEmb n u) ≤
          pArcScaleBound *
            @dist (stage n).space.Carrier (stage n).space.metric.toDist u v :=
  (nextStage (stage n)).2.2.2.2 u hu v hv

/-- Multi-step transition map `K_m → K_n` for `m ≤ n`. -/
def trans {m n : ℕ} (h : m ≤ n) : (stage m).space.Carrier → (stage n).space.Carrier :=
  Nat.leRec id (fun k _ f x ↦ stepEmb k (f x)) h

theorem trans_refl (m : ℕ) (x : (stage m).space.Carrier) : trans (le_refl m) x = x := by
  simp only [trans, Nat.leRec_self, id_eq]

theorem trans_succ {m n : ℕ} (h : m ≤ n) (x : (stage m).space.Carrier) :
    trans (Nat.le_succ_of_le h) x = stepEmb n (trans h x) := by
  unfold trans
  rw [Nat.leRec_succ]

theorem trans_trans {m n k : ℕ} (h1 : m ≤ n) (h2 : n ≤ k) (x : (stage m).space.Carrier) :
    trans h2 (trans h1 x) = trans (h1.trans h2) x := by
  induction h2 with
  | refl => exact trans_refl n (trans h1 x)
  | @step l hl ih =>
    rw [trans_succ hl, ih, trans_succ (h1.trans hl)]

theorem isometry_trans {m n : ℕ} (h : m ≤ n) : Isometry (trans h) := by
  induction h with
  | refl =>
    have heq : trans (le_refl m) = id := funext (trans_refl m)
    rw [heq]
    exact isometry_id
  | @step l hl ih =>
    have heq : trans (Nat.le_succ_of_le hl) = stepEmb l ∘ trans hl :=
      funext (trans_succ hl)
    rw [heq]
    exact (isometry_stepEmb l).comp ih

theorem trans_mem_net {m n : ℕ} (h : m ≤ n) {u : (stage m).space.Carrier}
    (hu : u ∈ (stage m).net) : trans h u ∈ (stage n).net := by
  induction h with
  | refl => rwa [trans_refl]
  | @step l hl ih =>
    rw [trans_succ hl]
    exact stepEmb_mem_net l ih

/-! ## 6. Isometric Direct Limit `IteratedPseudoArc` -/

/-- Raw disjoint union of all stages `K_n`. -/
abbrev PreColimit : Type := Σ n : ℕ, (stage n).space.Carrier

/-- Equivalence relation identifying points along the isometric inclusions `trans`. -/
def colimitRel (a b : PreColimit) : Prop :=
  trans (le_max_left a.1 b.1) a.2 = trans (le_max_right a.1 b.1) b.2

theorem colimitRel_iff_exists {a b : PreColimit} :
    colimitRel a b ↔ ∃ N, ∃ h1 : a.1 ≤ N, ∃ h2 : b.1 ≤ N, trans h1 a.2 = trans h2 b.2 := by
  constructor
  · intro h
    exact ⟨max a.1 b.1, le_max_left _ _, le_max_right _ _, h⟩
  · rintro ⟨N, h1, h2, heq⟩
    have hle : max a.1 b.1 ≤ N := max_le h1 h2
    apply (isometry_trans hle).injective
    rw [trans_trans, trans_trans]
    exact heq

/-- The `Setoid` on `PreColimit`. -/
def colimitSetoid : Setoid PreColimit where
  r := colimitRel
  iseqv :=
    { refl := fun a ↦ colimitRel_iff_exists.2 ⟨a.1, le_rfl, le_rfl, rfl⟩
      symm := fun h ↦ by
        obtain ⟨N, h1, h2, heq⟩ := colimitRel_iff_exists.1 h
        exact colimitRel_iff_exists.2 ⟨N, h2, h1, heq.symm⟩
      trans := fun h1 h2 ↦ by
        obtain ⟨N₁, ha₁, hb₁, heq₁⟩ := colimitRel_iff_exists.1 h1
        obtain ⟨N₂, hb₂, hc₂, heq₂⟩ := colimitRel_iff_exists.1 h2
        let N := max N₁ N₂
        refine colimitRel_iff_exists.2 ⟨N, ha₁.trans (le_max_left _ _),
          hc₂.trans (le_max_right _ _), ?_⟩
        rw [← trans_trans ha₁ (le_max_left N₁ N₂), heq₁,
          trans_trans hb₁ (le_max_left N₁ N₂), ← trans_trans hb₂ (le_max_right N₁ N₂),
          heq₂, trans_trans hc₂ (le_max_right N₁ N₂)] }

/-- The iterated pseudo-arc direct limit `X = ⋃_n K_n`. -/
def IteratedPseudoArc : Type := Quotient colimitSetoid

namespace IteratedPseudoArc

/-- Canonical inclusion of stage `n` into `IteratedPseudoArc`. -/
def incl (n : ℕ) (x : (stage n).space.Carrier) : IteratedPseudoArc :=
  Quotient.mk colimitSetoid ⟨n, x⟩

theorem incl_trans {m n : ℕ} (h : m ≤ n) (x : (stage m).space.Carrier) :
    incl n (trans h x) = incl m x :=
  Quotient.sound (colimitRel_iff_exists.2 ⟨n, le_rfl, h, trans_refl n _⟩)

/-- Raw distance on `PreColimit`. -/
def preDist (a b : PreColimit) : ℝ :=
  @dist (stage (max a.1 b.1)).space.Carrier (stage (max a.1 b.1)).space.metric.toDist
    (trans (le_max_left a.1 b.1) a.2) (trans (le_max_right a.1 b.1) b.2)

theorem preDist_eq_at {a b : PreColimit} {N : ℕ} (h1 : a.1 ≤ N) (h2 : b.1 ≤ N) :
    preDist a b =
      @dist (stage N).space.Carrier (stage N).space.metric.toDist
        (trans h1 a.2) (trans h2 b.2) := by
  have hle : max a.1 b.1 ≤ N := max_le h1 h2
  have hiso := (isometry_trans hle).dist_eq
    (trans (le_max_left a.1 b.1) a.2) (trans (le_max_right a.1 b.1) b.2)
  rw [trans_trans, trans_trans] at hiso
  exact hiso.symm

/-- Distance on `IteratedPseudoArc`. -/
def colimitDist : IteratedPseudoArc → IteratedPseudoArc → ℝ :=
  Quotient.lift₂ preDist fun a₁ b₁ a₂ b₂ ha hb ↦ by
    obtain ⟨N₁, ha1, ha2, heqa⟩ := colimitRel_iff_exists.1 ha
    obtain ⟨N₂, hb1, hb2, heqb⟩ := colimitRel_iff_exists.1 hb
    let N := max N₁ N₂
    rw [preDist_eq_at (N := N) (ha1.trans (le_max_left _ _)) (hb1.trans (le_max_right _ _)),
      preDist_eq_at (N := N) (ha2.trans (le_max_left _ _)) (hb2.trans (le_max_right _ _)),
      ← trans_trans ha1 (le_max_left N₁ N₂), heqa, trans_trans ha2 (le_max_left N₁ N₂),
      ← trans_trans hb1 (le_max_right N₁ N₂), heqb, trans_trans hb2 (le_max_right N₁ N₂)]

/-- `IteratedPseudoArc` is a `MetricSpace`. -/
instance instMetricSpace : MetricSpace IteratedPseudoArc where
  dist := colimitDist
  dist_self := Quotient.ind fun a ↦ by
    change preDist a a = 0
    rw [preDist_eq_at (N := a.1) le_rfl le_rfl]
    let _ : MetricSpace (stage a.1).space.Carrier := (stage a.1).space.metric
    exact dist_self _
  dist_comm := Quotient.ind₂ fun a b ↦ by
    change preDist a b = preDist b a
    let N := max a.1 b.1
    rw [preDist_eq_at (N := N) (le_max_left _ _) (le_max_right _ _),
      preDist_eq_at (N := N) (le_max_right _ _) (le_max_left _ _)]
    let _ : MetricSpace (stage N).space.Carrier := (stage N).space.metric
    exact dist_comm _ _
  dist_triangle := Quotient.ind fun a ↦ Quotient.ind₂ fun b c ↦ by
    change preDist a c ≤ preDist a b + preDist b c
    let N := max a.1 (max b.1 c.1)
    have ha : a.1 ≤ N := le_max_left _ _
    have hb : b.1 ≤ N := (le_max_left _ _).trans (le_max_right _ _)
    have hc : c.1 ≤ N := (le_max_right _ _).trans (le_max_right _ _)
    rw [preDist_eq_at (N := N) ha hc, preDist_eq_at (N := N) ha hb,
      preDist_eq_at (N := N) hb hc]
    let _ : MetricSpace (stage N).space.Carrier := (stage N).space.metric
    exact dist_triangle _ _ _
  eq_of_dist_eq_zero := fun {x y} ↦ Quotient.ind₂ (fun a b h ↦ by
    change preDist a b = 0 at h
    exact Quotient.sound (eq_of_dist_eq_zero h)) x y

/-- Each stage inclusion `incl n` is an isometry. -/
theorem isometry_incl (n : ℕ) : Isometry (incl n) :=
  Isometry.of_dist_eq fun x y ↦ by
    change preDist ⟨n, x⟩ ⟨n, y⟩ = dist x y
    rw [preDist_eq_at (N := n) le_rfl le_rfl, trans_refl, trans_refl]

/-- `IteratedPseudoArc` is `σ`-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace IteratedPseudoArc := by
  refine ⟨⟨fun n ↦ range (incl n), fun n ↦ ?_, ?_⟩⟩
  · let _ : CompactSpace (stage n).space.Carrier := (stage n).space.compact
    exact isCompact_range (isometry_incl n).continuous
  · ext z
    simp only [mem_iUnion, mem_range, mem_univ, iff_true]
    refine Quotient.inductionOn z fun ⟨n, x⟩ ↦ ⟨n, x, rfl⟩

/-- `IteratedPseudoArc` is separable (hence second countable). -/
theorem separableSpace : TopologicalSpace.SeparableSpace IteratedPseudoArc := by
  let D : Set IteratedPseudoArc := ⋃ n : ℕ, incl n '' ((stage n).net : Set (stage n).space.Carrier)
  have hDcnt : D.Countable :=
    countable_iUnion fun n ↦ ((stage n).net.finite_toSet.countable).image _
  refine ⟨⟨D, hDcnt, Metric.dense_iff.2 fun z ε hε ↦ ?_⟩⟩
  refine Quotient.inductionOn z fun ⟨m, x⟩ ↦ ?_
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
  let N := max m k
  let xN := trans (le_max_left m k) x
  obtain ⟨y, hyNet, hxy⟩ := (stage N).net_dense xN
  refine ⟨incl N y, ?_, mem_iUnion.2 ⟨N, mem_image_of_mem _ hyNet⟩⟩
  change dist (incl N y) (Quotient.mk colimitSetoid ⟨m, x⟩) < ε
  have hzx : (Quotient.mk colimitSetoid ⟨m, x⟩ : IteratedPseudoArc) = incl N xN :=
    (incl_trans (le_max_left m k) x).symm
  rw [hzx, dist_comm, (isometry_incl N).dist_eq xN y]
  have hpow : (1 : ℝ) / (2 : ℝ) ^ N ≤ (1 / 2 : ℝ) ^ k := by
    rw [← one_div_pow]
    exact pow_le_pow_of_le_one (a := (1 / 2 : ℝ)) (by norm_num) (by norm_num) (le_max_right m k)
  linarith

/-- `IteratedPseudoArc` is second countable. -/
theorem secondCountableTopology : SecondCountableTopology IteratedPseudoArc := by
  have _ : TopologicalSpace.SeparableSpace IteratedPseudoArc := separableSpace
  infer_instance

/-- `IteratedPseudoArc` is preconnected (increasing union of connected compact stages). -/
theorem preconnectedSpace : PreconnectedSpace IteratedPseudoArc := by
  let z₀ : IteratedPseudoArc := incl 0 pArcEnd0
  have hconn : ∀ n : ℕ, IsConnected (range (incl n)) := fun n ↦ by
    let _ : ConnectedSpace (stage n).space.Carrier := (stage n).space.connected
    exact isConnected_range (isometry_incl n).continuous
  have hz₀ : ∀ n : ℕ, z₀ ∈ range (incl n) := fun n ↦
    ⟨trans (Nat.zero_le n) pArcEnd0, incl_trans (Nat.zero_le n) pArcEnd0⟩
  have huniv : (univ : Set IteratedPseudoArc) = ⋃ n : ℕ, range (incl n) := by
    ext z
    simp only [mem_univ, mem_iUnion, mem_range, true_iff]
    refine Quotient.inductionOn z fun ⟨n, x⟩ ↦ ⟨n, x, rfl⟩
  exact ⟨huniv.symm ▸
    isPreconnected_iUnion ⟨z₀, mem_iInter.2 hz₀⟩ (fun n ↦ (hconn n).isPreconnected)⟩

/-- Helper: given a point `x = incl N a` and `m₀ ≤ N`, build a connected subset containing
`incl N a` and `incl N a_N` (the nearest point in `(stage N).net`) inside
`ball (incl N a) (3 * pArcScaleBound / 2 ^ m₀)`. -/
private theorem exists_connected_tail {m₀ N : ℕ} (hmN : m₀ ≤ N)
    (a : (stage N).space.Carrier) :
    ∃ (aN : (stage N).space.Carrier) (T : Set IteratedPseudoArc),
      aN ∈ (stage N).net ∧
      @dist (stage N).space.Carrier (stage N).space.metric.toDist a aN < 1 / (2 : ℝ) ^ N ∧
      IsConnected T ∧
      incl N a ∈ T ∧ incl N aN ∈ T ∧
      ∀ w ∈ T, dist w (incl N a) < 3 * pArcScaleBound / (2 : ℝ) ^ m₀ := by
  have hpick : ∀ k : ℕ, ∃ y ∈ (stage (N + k)).net,
      @dist (stage (N + k)).space.Carrier (stage (N + k)).space.metric.toDist
        (trans (Nat.le_add_right N k) a) y < 1 / (2 : ℝ) ^ (N + k) := fun k ↦
    (stage (N + k)).net_dense _
  choose y hyNet hydist using hpick
  have hlink : ∀ k : ℕ, ∃ M : Set IteratedPseudoArc,
      IsConnected M ∧
      incl (N + k) (y k) ∈ M ∧ incl (N + (k + 1)) (y (k + 1)) ∈ M ∧
      ∀ w ∈ M, dist w (incl N a) < 3 * pArcScaleBound / (2 : ℝ) ^ m₀ := fun k ↦ by
    let u : (stage (N + k + 1)).space.Carrier := stepEmb (N + k) (y k)
    let v : (stage (N + k + 1)).space.Carrier := y (k + 1)
    have huNet : u ∈ (stage (N + k + 1)).net := stepEmb_mem_net (N + k) (hyNet k)
    have hvNet : v ∈ (stage (N + k + 1)).net := hyNet (k + 1)
    obtain ⟨M₀, hM₀conn, huM, hvM, hM₀dist⟩ := exists_connected_step (N + k + 1) huNet hvNet
    let _ : MetricSpace (stage (N + k + 1)).space.Carrier := (stage (N + k + 1)).space.metric
    let _ : MetricSpace (stage (N + k + 2)).space.Carrier := (stage (N + k + 2)).space.metric
    have hMconn : IsConnected (incl (N + k + 2) '' M₀) :=
      hM₀conn.image _ (isometry_incl (N + k + 2)).continuous.continuousOn
    have hu_eq : incl (N + k + 2) (stepEmb (N + k + 1) u) = incl (N + k) (y k) := by
      have h1 : incl (N + k + 2) (stepEmb (N + k + 1) u) = incl (N + k + 1) u := by
        simpa only [trans_succ (le_refl _), trans_refl] using
          incl_trans (Nat.le_succ (N + k + 1)) u
      have h2 : incl (N + k + 1) u = incl (N + k) (y k) := by
        simpa only [u, trans_succ (le_refl _), trans_refl] using
          incl_trans (Nat.le_succ (N + k)) (y k)
      exact h1.trans h2
    have hv_eq : incl (N + k + 2) (stepEmb (N + k + 1) v) = incl (N + (k + 1)) (y (k + 1)) := by
      have h := incl_trans (Nat.le_succ (N + k + 1)) v
      rw [trans_succ (le_refl _), trans_refl] at h
      exact h
    refine ⟨incl (N + k + 2) '' M₀, hMconn,
      hu_eq ▸ mem_image_of_mem _ huM, hv_eq ▸ mem_image_of_mem _ hvM, ?_⟩
    rintro _ ⟨w, hwM, rfl⟩
    have h1 : dist (incl (N + k + 2) w) (incl (N + k) (y k)) ≤
        pArcScaleBound * dist u v := by
      rw [← hu_eq, (isometry_incl (N + k + 2)).dist_eq]
      exact hM₀dist w hwM
    have ha_yk : dist (incl (N + k) (y k)) (incl N a) < 1 / (2 : ℝ) ^ (N + k) := by
      have h1' : incl N a = incl (N + k) (trans (Nat.le_add_right N k) a) :=
        (incl_trans (Nat.le_add_right N k) a).symm
      rw [h1', dist_comm, (isometry_incl (N + k)).dist_eq]
      exact hydist k
    have ha_yk1 : dist (incl (N + (k + 1)) (y (k + 1))) (incl N a) <
        1 / (2 : ℝ) ^ (N + (k + 1)) := by
      have h1' : incl N a = incl (N + (k + 1)) (trans (Nat.le_add_right N (k + 1)) a) :=
        (incl_trans (Nat.le_add_right N (k + 1)) a).symm
      rw [h1', dist_comm, (isometry_incl (N + (k + 1))).dist_eq]
      exact hydist (k + 1)
    have huv : dist u v < 2 / (2 : ℝ) ^ (N + k) := by
      have hdeq : dist u v = dist (incl (N + k) (y k)) (incl (N + (k + 1)) (y (k + 1))) := by
        have h2 : incl (N + k + 1) u = incl (N + k) (y k) := by
          simpa only [u, trans_succ (le_refl _), trans_refl] using
            incl_trans (Nat.le_succ (N + k)) (y k)
        rw [← h2]
        exact ((isometry_incl (N + k + 1)).dist_eq u v).symm
      rw [hdeq]
      have htri := dist_triangle_right (incl (N + k) (y k)) (incl (N + (k + 1)) (y (k + 1)))
        (incl N a)
      have hpow : (1 : ℝ) / (2 : ℝ) ^ (N + (k + 1)) ≤ 1 / (2 : ℝ) ^ (N + k) := by
        apply one_div_le_one_div_of_le (by positivity)
        exact pow_le_pow_right₀ (by norm_num) (by omega)
      have hsum : (1 : ℝ) / (2 : ℝ) ^ (N + k) + 1 / (2 : ℝ) ^ (N + k) =
          2 / (2 : ℝ) ^ (N + k) := by ring
      linarith
    have htri := dist_triangle (incl (N + k + 2) w) (incl (N + k) (y k)) (incl N a)
    have hCpos : 0 < pArcScaleBound := lt_of_lt_of_le zero_lt_one one_le_pArcScaleBound
    have hC1 : 1 ≤ pArcScaleBound := one_le_pArcScaleBound
    have hpow2 : (1 : ℝ) / (2 : ℝ) ^ (N + k) ≤ 1 / (2 : ℝ) ^ m₀ := by
      apply one_div_le_one_div_of_le (by positivity)
      exact pow_le_pow_right₀ (by norm_num) (by omega)
    have hmul1 : pArcScaleBound * dist u v < pArcScaleBound * (2 / (2 : ℝ) ^ (N + k)) :=
      mul_lt_mul_of_pos_left huv hCpos
    have hmul2 : pArcScaleBound * (2 / (2 : ℝ) ^ (N + k)) + 1 / (2 : ℝ) ^ (N + k) ≤
        3 * pArcScaleBound / (2 : ℝ) ^ m₀ := by
      have hstep : pArcScaleBound * (2 / (2 : ℝ) ^ (N + k)) + 1 / (2 : ℝ) ^ (N + k) =
          (2 * pArcScaleBound + 1) * (1 / (2 : ℝ) ^ (N + k)) := by ring
      have hstep2 : (3 * pArcScaleBound) * (1 / (2 : ℝ) ^ m₀) =
          3 * pArcScaleBound / (2 : ℝ) ^ m₀ := by ring
      rw [hstep, ← hstep2]
      exact mul_le_mul (by linarith) hpow2 (by positivity) (by linarith)
    linarith
  choose M hMconn hMy0 hMy1 hMrad using hlink
  let chain : Set IteratedPseudoArc := ⋃ k : ℕ, M k
  have hprefix : ∀ n : ℕ, IsConnected (⋃ k ≤ n, M k) := by
    intro n
    induction n with
    | zero =>
      have heq : (⋃ k ≤ 0, M k) = M 0 := by ext z; simp only [nonpos_iff_eq_zero,
          iUnion_iUnion_eq_left]
      rw [heq]; exact hMconn 0
    | succ n ih =>
      have heq : (⋃ k ≤ n + 1, M k) = (⋃ k ≤ n, M k) ∪ M (n + 1) := by
        ext z
        simp only [mem_iUnion, mem_union]
        constructor
        · rintro ⟨k, hk, hzk⟩
          rcases Nat.le_succ_iff.1 hk with h | rfl
          · exact Or.inl ⟨k, h, hzk⟩
          · exact Or.inr hzk
        · rintro (⟨k, h, hzk⟩ | hz)
          · exact ⟨k, Nat.le_succ_of_le h, hzk⟩
          · exact ⟨n + 1, le_rfl, hz⟩
      rw [heq]
      refine ⟨ih.nonempty.mono subset_union_left,
        ih.isPreconnected.union' ?_ (hMconn (n + 1)).isPreconnected⟩
      exact ⟨incl (N + (n + 1)) (y (n + 1)),
        mem_iUnion₂.2 ⟨n, le_rfl, hMy1 n⟩, hMy0 (n + 1)⟩
  have hchain_conn : IsConnected chain := by
    have heq : chain = ⋃ n : ℕ, (⋃ k ≤ n, M k) := by
      ext z
      simp only [chain, mem_iUnion]
      exact ⟨fun ⟨k, hk⟩ ↦ ⟨k, k, le_rfl, hk⟩, fun ⟨_, k, _, hk⟩ ↦ ⟨k, hk⟩⟩
    rw [heq]
    have hz0 : ∀ n : ℕ, incl N (y 0) ∈ ⋃ k ≤ n, M k := fun n ↦
      mem_iUnion₂.2 ⟨0, Nat.zero_le n, by simpa only [Nat.add_zero] using hMy0 0⟩
    exact ⟨⟨incl N (y 0), mem_iUnion.2 ⟨0, hz0 0⟩⟩,
      isPreconnected_iUnion ⟨incl N (y 0), mem_iInter.2 hz0⟩
        (fun n ↦ (hprefix n).isPreconnected)⟩
  have hcl : incl N a ∈ closure chain := by
    rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
    refine ⟨incl (N + k) (y k), mem_iUnion.2 ⟨k, hMy0 k⟩, ?_⟩
    have h1' : incl N a = incl (N + k) (trans (Nat.le_add_right N k) a) :=
      (incl_trans (Nat.le_add_right N k) a).symm
    rw [h1', (isometry_incl (N + k)).dist_eq]
    have hpow : (1 : ℝ) / (2 : ℝ) ^ (N + k) ≤ (1 / 2 : ℝ) ^ k := by
      rw [← one_div_pow]
      exact pow_le_pow_of_le_one (a := (1 / 2 : ℝ)) (by norm_num) (by norm_num) (by omega)
    exact (hydist k).trans_le (hpow.trans hk.le) |>.trans_le le_rfl |> fun _ ↦
      (hydist k).trans_le hpow |>.trans hk
  let T : Set IteratedPseudoArc := insert (incl N a) chain
  have hTconn : IsConnected T :=
    ⟨⟨incl N a, mem_insert _ _⟩,
      hchain_conn.isPreconnected.subset_closure (subset_insert _ _)
        (insert_subset hcl subset_closure)⟩
  refine ⟨y 0, T, by simpa using hyNet 0, by simpa [trans_refl] using hydist 0, hTconn,
    mem_insert _ _, mem_insert_of_mem _ (mem_iUnion.2 ⟨0, by simpa using hMy0 0⟩), ?_⟩
  rintro w (rfl | hw)
  · rw [dist_self]
    have hCpos : 0 < pArcScaleBound := lt_of_lt_of_le zero_lt_one one_le_pArcScaleBound
    positivity
  · obtain ⟨k, hwk⟩ := mem_iUnion.1 hw
    exact hMrad k w hwk

/-- `IteratedPseudoArc` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace IteratedPseudoArc := by
  have hjoin : ∀ (x : IteratedPseudoArc) (ε : ℝ), 0 < ε →
      ∃ δ > 0, ∀ z ∈ Metric.ball x δ,
        ∃ S : Set IteratedPseudoArc, IsConnected S ∧ x ∈ S ∧ z ∈ S ∧ S ⊆ Metric.ball x ε := by
    intro x ε hε
    have hCpos : 0 < pArcScaleBound := lt_of_lt_of_le zero_lt_one one_le_pArcScaleBound
    obtain ⟨m₀, hm₀⟩ := exists_pow_lt_of_lt_one
      (show 0 < ε / (8 * pArcScaleBound) by positivity) (show (1 / 2 : ℝ) < 1 by norm_num)
    have hbound : 8 * pArcScaleBound / (2 : ℝ) ^ m₀ < ε := by
      have h1 : (1 : ℝ) / (2 : ℝ) ^ m₀ < ε / (8 * pArcScaleBound) := by
        simpa only [one_div, inv_pow] using hm₀
      have h2 := (lt_div_iff₀' (show 0 < 8 * pArcScaleBound by positivity)).1 h1
      have h3 : 8 * pArcScaleBound * (1 / (2 : ℝ) ^ m₀) = 8 * pArcScaleBound / (2 : ℝ) ^ m₀ := by
        ring
      linarith
    refine ⟨1 / (2 : ℝ) ^ m₀, by positivity, fun z hz ↦ ?_⟩
    rw [Metric.mem_ball] at hz
    refine Quotient.inductionOn₂ x z (fun ⟨m₁, a₁⟩ ⟨m₂, a₂⟩ hz ↦ ?_) hz
    let N := max m₀ (max m₁ m₂)
    have hmN : m₀ ≤ N := le_max_left _ _
    have h1N : m₁ ≤ N := (le_max_left _ _).trans (le_max_right _ _)
    have h2N : m₂ ≤ N := (le_max_right _ _).trans (le_max_right _ _)
    let a : (stage N).space.Carrier := trans h1N a₁
    let b : (stage N).space.Carrier := trans h2N a₂
    have ha_eq : incl N a = Quotient.mk colimitSetoid ⟨m₁, a₁⟩ := incl_trans h1N a₁
    have hb_eq : incl N b = Quotient.mk colimitSetoid ⟨m₂, a₂⟩ := incl_trans h2N a₂
    rw [← ha_eq, ← hb_eq] at hz ⊢
    obtain ⟨aN, Tx, haN_net, ha_aN, hTx_conn, ha_Tx, haN_Tx, hTx_rad⟩ :=
      exists_connected_tail hmN a
    obtain ⟨bN, Ty, hbN_net, hb_bN, hTy_conn, hb_Ty, hbN_Ty, hTy_rad⟩ :=
      exists_connected_tail hmN b
    obtain ⟨M₀, hM₀conn, haM, hbM, hM₀dist⟩ := exists_connected_step N haN_net hbN_net
    let _ : MetricSpace (stage N).space.Carrier := (stage N).space.metric
    let _ : MetricSpace (stage (N + 1)).space.Carrier := (stage (N + 1)).space.metric
    let M : Set IteratedPseudoArc := incl (N + 1) '' M₀
    have hMconn : IsConnected M := hM₀conn.image _ (isometry_incl (N + 1)).continuous.continuousOn
    have haM' : incl N aN ∈ M := by
      have heq : incl (N + 1) (stepEmb N aN) = incl N aN := by
        simpa only [trans_succ (le_refl _), trans_refl] using incl_trans (Nat.le_succ N) aN
      exact heq ▸ mem_image_of_mem _ haM
    have hbM' : incl N bN ∈ M := by
      have heq : incl (N + 1) (stepEmb N bN) = incl N bN := by
        simpa only [trans_succ (le_refl _), trans_refl] using incl_trans (Nat.le_succ N) bN
      exact heq ▸ mem_image_of_mem _ hbM
    let S : Set IteratedPseudoArc := (Tx ∪ M) ∪ Ty
    have hTxM : IsConnected (Tx ∪ M) :=
      ⟨hTx_conn.nonempty.mono subset_union_left,
        hTx_conn.isPreconnected.union' ⟨incl N aN, haN_Tx, haM'⟩ hMconn.isPreconnected⟩
    have hSconn : IsConnected S :=
      ⟨hTxM.nonempty.mono subset_union_left,
        hTxM.isPreconnected.union' ⟨incl N bN, Or.inr hbM', hbN_Ty⟩ hTy_conn.isPreconnected⟩
    refine ⟨S, hSconn, Or.inl (Or.inl ha_Tx), Or.inr hb_Ty, fun w hw ↦ ?_⟩
    rw [Metric.mem_ball]
    have hpow : (1 : ℝ) / (2 : ℝ) ^ N ≤ 1 / (2 : ℝ) ^ m₀ := by
      apply one_div_le_one_div_of_le (by positivity)
      exact pow_le_pow_right₀ (by norm_num) hmN
    have hC1 : 1 ≤ pArcScaleBound := one_le_pArcScaleBound
    rcases hw with (hwTx | ⟨w₀, hw₀M, rfl⟩) | hwTy
    · have h1 := hTx_rad w hwTx
      have hpos : (0 : ℝ) < (2 : ℝ) ^ m₀ := by positivity
      have h2 : 3 * pArcScaleBound / (2 : ℝ) ^ m₀ ≤ 8 * pArcScaleBound / (2 : ℝ) ^ m₀ :=
        div_le_div_of_nonneg_right (by linarith) hpos.le
      linarith
    · have heq : incl (N + 1) (stepEmb N aN) = incl N aN := by
        simpa only [trans_succ (le_refl _), trans_refl] using incl_trans (Nat.le_succ N) aN
      have h1 : dist (incl (N + 1) w₀) (incl N aN) ≤ pArcScaleBound * dist aN bN := by
        rw [← heq, (isometry_incl (N + 1)).dist_eq]
        exact hM₀dist w₀ hw₀M
      have hab : dist a b < 1 / (2 : ℝ) ^ m₀ := by
        rwa [(isometry_incl N).dist_eq, dist_comm] at hz
      have haNbN : dist aN bN < 3 / (2 : ℝ) ^ m₀ := by
        have t1 := dist_triangle aN a b
        have t2 := dist_triangle aN b bN
        rw [dist_comm aN a] at t1
        have h3 : (1 : ℝ) / (2 : ℝ) ^ m₀ + 1 / (2 : ℝ) ^ m₀ + 1 / (2 : ℝ) ^ m₀ =
            3 / (2 : ℝ) ^ m₀ := by ring
        linarith
      have hmul : pArcScaleBound * dist aN bN < 3 * pArcScaleBound / (2 : ℝ) ^ m₀ := by
        have hlt := mul_lt_mul_of_pos_left haNbN hCpos
        have h3 : pArcScaleBound * (3 / (2 : ℝ) ^ m₀) = 3 * pArcScaleBound / (2 : ℝ) ^ m₀ := by
          ring
        linarith
      have hda_aN : dist (incl N aN) (incl N a) < 1 / (2 : ℝ) ^ m₀ := by
        rw [dist_comm, (isometry_incl N).dist_eq]
        exact ha_aN.trans_le hpow
      have htri := dist_triangle (incl (N + 1) w₀) (incl N aN) (incl N a)
      have hpos : (0 : ℝ) < (2 : ℝ) ^ m₀ := by positivity
      have hstep : 3 * pArcScaleBound / (2 : ℝ) ^ m₀ + 1 / (2 : ℝ) ^ m₀ ≤
          8 * pArcScaleBound / (2 : ℝ) ^ m₀ := by
        rw [← add_div]
        exact div_le_div_of_nonneg_right (by linarith) hpos.le
      linarith
    · have h1 := hTy_rad w hwTy
      have htri := dist_triangle w (incl N b) (incl N a)
      have hpos : (0 : ℝ) < (2 : ℝ) ^ m₀ := by positivity
      have hstep : 3 * pArcScaleBound / (2 : ℝ) ^ m₀ + 1 / (2 : ℝ) ^ m₀ ≤
          8 * pArcScaleBound / (2 : ℝ) ^ m₀ := by
        rw [← add_div]
        exact div_le_div_of_nonneg_right (by linarith) hpos.le
      linarith
  refine ⟨fun x ↦ ⟨fun U ↦ ?_⟩⟩
  constructor
  · intro hU
    obtain ⟨U₀, hU₀U, hU₀o, hxU₀⟩ := mem_nhds_iff.1 hU
    let C : Set IteratedPseudoArc := connectedComponentIn U₀ x
    have hCo : IsOpen C := by
      rw [isOpen_iff_mem_nhds]
      intro y hyC
      have hyU₀ : y ∈ U₀ := connectedComponentIn_subset U₀ x hyC
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU₀o y hyU₀
      obtain ⟨δ, hδ, hS⟩ := hjoin y ε hε
      refine mem_of_superset (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self hδ)) fun z hz ↦ ?_
      obtain ⟨S, hSconn, hyS, hzS, hSball⟩ := hS z hz
      have hSsub : S ⊆ connectedComponentIn U₀ y :=
        hSconn.isPreconnected.subset_connectedComponentIn hyS (hSball.trans hball)
      change z ∈ connectedComponentIn U₀ x
      rw [connectedComponentIn_eq hyC]
      exact hSsub hzS
    exact ⟨C, ⟨hCo, mem_connectedComponentIn hxU₀, isConnected_connectedComponentIn_iff.2 hxU₀⟩,
      (connectedComponentIn_subset U₀ x).trans hU₀U⟩
  · rintro ⟨V, ⟨hVo, hxV, -⟩, hVU⟩
    exact mem_of_superset (hVo.mem_nhds hxV) hVU

/-- `IteratedPseudoArc` is totally path disconnected (every continuous path into it is constant). -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace IteratedPseudoArc := by
  let ι : Type := Σ n : ℕ, Fin (stage n).space.pieces.length
  let C : ι → Set IteratedPseudoArc := fun ⟨n, i⟩ ↦
    incl n '' (stage n).space.pieces[i.val]
  have hCcomp : ∀ idx : ι, IsCompact (C idx) := fun ⟨n, i⟩ ↦ by
    let _ : MetricSpace (stage n).space.Carrier := (stage n).space.metric
    exact ((stage n).space.pieces_compact _ (List.getElem_mem i.isLt)).image
      (isometry_incl n).continuous
  have hCtpd : ∀ idx : ι, TotallyPathDisconnectedSpace (C idx) := fun ⟨n, i⟩ ↦ by
    let _ : MetricSpace (stage n).space.Carrier := (stage n).space.metric
    exact totallyPathDisconnectedSpace_image_of_isEmbedding (isometry_incl n).isEmbedding
      ((stage n).space.pieces_tpd _ (List.getElem_mem i.isLt))
  have hCcov : ⋃ idx : ι, C idx = univ := by
    ext z
    simp only [mem_iUnion, mem_univ, iff_true]
    refine Quotient.inductionOn z fun ⟨n, x⟩ ↦ ?_
    obtain ⟨s, hs, hxs⟩ := (stage n).space.pieces_cover x
    obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hs
    exact ⟨⟨n, ⟨i, hi⟩⟩, mem_image_of_mem _ hxs⟩
  exact totallyPathDisconnectedSpace_of_iUnion_compact C hCcomp hCtpd hCcov

/-- `IteratedPseudoArc` is nontrivial (contains `incl 0 pArcEnd0 ≠ incl 0 pArcEnd1`). -/
theorem nontrivial : Nontrivial IteratedPseudoArc :=
  ⟨⟨incl 0 pArcEnd0, incl 0 pArcEnd1,
    fun h ↦ pArcEnd0_ne_pArcEnd1 ((isometry_incl 0).injective h)⟩⟩

/-- `IteratedPseudoArc` is not path preconnected. -/
theorem not_pathPreconnectedSpace : ¬TopologyByExample.PathPreconnectedSpace IteratedPseudoArc := by
  intro h
  have _ : Nontrivial IteratedPseudoArc := nontrivial
  obtain ⟨a, b, hab⟩ := exists_pair_ne IteratedPseudoArc
  exact hab (totallyPathDisconnectedSpace.eq_of_joined a b (h.joined a b))

/-- `IteratedPseudoArc` is not locally path connected. -/
theorem not_locallyPathConnectedSpace : ¬LocallyPathConnectedSpace IteratedPseudoArc := by
  intro hLPC
  have _ : PreconnectedSpace IteratedPseudoArc := preconnectedSpace
  let x₀ : IteratedPseudoArc := incl 0 pArcEnd0
  let P : Set IteratedPseudoArc := pathComponent x₀
  have hPo : IsOpen P := by
    rw [isOpen_iff_mem_nhds]
    intro y hy
    obtain ⟨V, ⟨hVy, hVpc⟩, _⟩ := (hLPC.path_connected_basis y).mem_iff.1 univ_mem
    refine mem_of_superset hVy fun z hz ↦ ?_
    exact hy.trans (hVpc.joinedIn y (mem_of_mem_nhds hVy) z hz).joined
  have hPc : IsClosed P := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro y hy
    obtain ⟨V, ⟨hVy, hVpc⟩, _⟩ := (hLPC.path_connected_basis y).mem_iff.1 univ_mem
    refine mem_of_superset hVy fun z hz hzP ↦ hy ?_
    exact hzP.trans (hVpc.joinedIn z hz y (mem_of_mem_nhds hVy)).joined
  have heq : P = univ := IsClopen.eq_univ ⟨hPc, hPo⟩ ⟨x₀, mem_pathComponent_self x₀⟩
  have hpc : TopologyByExample.PathPreconnectedSpace IteratedPseudoArc :=
    ⟨fun a b ↦ by
      have ha : a ∈ P := heq.symm ▸ mem_univ a
      have hb : b ∈ P := heq.symm ▸ mem_univ b
      exact ha.symm.trans hb⟩
  exact not_pathPreconnectedSpace hpc

end IteratedPseudoArc

end TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

end
