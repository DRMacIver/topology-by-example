/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Kuratowski
public import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.InductiveDimension.Classes
import Mathlib.Tactic

/-!
# Legs with arms

Let `π : W → C` be a continuous map of zero-dimensional compact metric spaces and let `o w` be, for
each `w ∈ W`, an antitone nonnegative function on the unit interval which vanishes at `1`, and
which depends continuously on `w`. The space of legs and arms has a leg for each point of `C`, the
legs having a common starting point, and for each `w` an arm at distance `o w h` from the leg of
`π w` at the height `h`. The arm joins the leg at the least zero of `o w`.

We prove that a closed preconnected subset contains, with two points of a leg or of an arm, the
points between them.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.LegArms

/-- The space of bounded real sequences. -/
abbrev Linf : Type := lp (fun _ : ℕ ↦ ℝ) ⊤

/-- The data for a space of legs and arms. -/
structure Arms (C W : Type) [TopologicalSpace C] [TopologicalSpace W] where
  /-- The leg of an arm. -/
  π : W → C
  /-- The leg depends continuously on the arm. -/
  continuous_π : Continuous π
  /-- The distance of the arm from the leg. -/
  o : W → ℝ → ℝ
  /-- The distance is continuous. -/
  continuous_o : Continuous fun q : W × ℝ ↦ o q.1 q.2
  /-- The distance is antitone in the height. -/
  anti : ∀ w, Antitone (o w)
  /-- The distance vanishes at the end of the leg. -/
  one : ∀ w, o w 1 = 0
  /-- The distance is nonnegative. -/
  nonneg : ∀ w h, 0 ≤ o w h

variable {C W : Type} [MetricSpace C] [MetricSpace W]

namespace Arms

variable (𝒜 : Arms C W)

/-- The parameters: an arm, a height and a distance from the leg. -/
def P : Set (W × ℝ × ℝ) := {q | q.2.1 ∈ Icc (0 : ℝ) 1 ∧ (q.2.2 = 0 ∨ q.2.2 = 𝒜.o q.1 q.2.1)}

theorem isCompact_P [CompactSpace W] : IsCompact 𝒜.P := by
  have hc : Continuous fun q : W × ℝ ↦ (q.1, q.2, 𝒜.o q.1 q.2) :=
    continuous_fst.prodMk (continuous_snd.prodMk 𝒜.continuous_o)
  have h₁ := (isCompact_univ (X := W)).prod (isCompact_Icc (a := (0 : ℝ)) (b := 1))
  have h₂ := h₁.prod (isCompact_singleton (x := (0 : ℝ)))
  convert (h₁.image hc).union (h₁.image (f := fun q : W × ℝ ↦ (q.1, q.2, (0 : ℝ))) (by fun_prop))
  ext ⟨w, h, r⟩
  constructor
  · rintro ⟨hh, hr | hr⟩
    · exact Or.inr ⟨(w, h), ⟨mem_univ _, hh⟩, by rw [show r = 0 from hr]⟩
    · exact Or.inl ⟨(w, h), ⟨mem_univ _, hh⟩, by rw [show r = _ from hr]⟩
  · rintro (⟨⟨w', h'⟩, ⟨-, hh⟩, he⟩ | ⟨⟨w', h'⟩, ⟨-, hh⟩, he⟩) <;> obtain ⟨rfl, rfl, rfl⟩ := he
    · exact ⟨hh, Or.inr rfl⟩
    · exact ⟨hh, Or.inl rfl⟩

variable {𝒜} in
theorem mem_P_zero {w : W} {h : ℝ} (hh : h ∈ Icc (0 : ℝ) 1) : (w, h, (0 : ℝ)) ∈ 𝒜.P :=
  ⟨hh, Or.inl rfl⟩

variable {𝒜} in
theorem mem_P_o {w : W} {h : ℝ} (hh : h ∈ Icc (0 : ℝ) 1) : (w, h, 𝒜.o w h) ∈ 𝒜.P :=
  ⟨hh, Or.inr rfl⟩

variable {𝒜} in
theorem nonneg_of_mem {q : W × ℝ × ℝ} (hq : q ∈ 𝒜.P) : 0 ≤ q.2.2 := by
  rcases hq.2 with h | h
  · exact h.ge
  · exact h ▸ 𝒜.nonneg _ _

variable [CompactSpace C] [CompactSpace W]

/-- The point with given parameters. -/
noncomputable def Φ (q : W × ℝ × ℝ) : ℝ × ℝ × Linf × Linf :=
  (q.2.1, q.2.2, q.2.1 • kuratowskiEmbedding C (𝒜.π q.1), q.2.2 • kuratowskiEmbedding W q.1)

theorem continuous_Φ : Continuous 𝒜.Φ := by
  have h₁ : Continuous fun q : W × ℝ × ℝ ↦ kuratowskiEmbedding C (𝒜.π q.1) :=
    (kuratowskiEmbedding.isometry C).continuous.comp (𝒜.continuous_π.comp continuous_fst)
  have h₂ : Continuous fun q : W × ℝ × ℝ ↦ kuratowskiEmbedding W q.1 :=
    (kuratowskiEmbedding.isometry W).continuous.comp continuous_fst
  unfold Φ
  fun_prop

theorem Φ_eq_iff {q q' : W × ℝ × ℝ} : 𝒜.Φ q = 𝒜.Φ q' ↔ q.2.1 = q'.2.1 ∧ q.2.2 = q'.2.2 ∧
    (q.2.1 = 0 ∨ 𝒜.π q.1 = 𝒜.π q'.1) ∧ (q.2.2 = 0 ∨ q.1 = q'.1) := by
  simp only [Φ, Prod.mk.injEq]
  constructor
  · rintro ⟨h₁, h₂, h₃, h₄⟩
    refine ⟨h₁, h₂, ?_, ?_⟩
    · rw [← h₁] at h₃
      refine or_iff_not_imp_left.mpr fun h ↦ (kuratowskiEmbedding.isometry C).injective ?_
      exact smul_right_injective _ h h₃
    · rw [← h₂] at h₄
      refine or_iff_not_imp_left.mpr fun h ↦ (kuratowskiEmbedding.isometry W).injective ?_
      exact smul_right_injective _ h h₄
  · rintro ⟨h₁, h₂, h₃, h₄⟩
    refine ⟨h₁, h₂, ?_, ?_⟩
    · rcases h₃ with h | h
      · rw [← h₁, h, zero_smul, zero_smul]
      · rw [h₁, h]
    · rcases h₄ with h | h
      · rw [← h₂, h, zero_smul, zero_smul]
      · rw [h₂, h]

/-- The space of legs and arms. -/
noncomputable def carrier : Set (ℝ × ℝ × Linf × Linf) := 𝒜.Φ '' 𝒜.P

theorem isCompact_carrier : IsCompact 𝒜.carrier := 𝒜.isCompact_P.image 𝒜.continuous_Φ

variable {𝒜} {K : Set (ℝ × ℝ × Linf × Linf)}

/-- A preconnected set is not split by two closed sets of parameters. -/
theorem split (hK : IsPreconnected K) (hKX : K ⊆ 𝒜.carrier) {S T : Set (W × ℝ × ℝ)}
    (hS : IsClosed S) (hT : IsClosed T) (hST : ∀ q ∈ 𝒜.P, q ∈ S ∨ q ∈ T)
    (hd : ∀ q ∈ 𝒜.P, ∀ q' ∈ 𝒜.P, q ∈ S → q' ∈ T → 𝒜.Φ q = 𝒜.Φ q' → 𝒜.Φ q ∉ K)
    {a b : W × ℝ × ℝ} (ha : a ∈ 𝒜.P) (haS : a ∈ S) (haK : 𝒜.Φ a ∈ K) (hb : b ∈ 𝒜.P)
    (hbT : b ∈ T) (hbK : 𝒜.Φ b ∈ K) : False := by
  have hS' : IsClosed (𝒜.Φ '' (𝒜.P ∩ S)) :=
    ((𝒜.isCompact_P.inter_right hS).image 𝒜.continuous_Φ).isClosed
  have hT' : IsClosed (𝒜.Φ '' (𝒜.P ∩ T)) :=
    ((𝒜.isCompact_P.inter_right hT).image 𝒜.continuous_Φ).isClosed
  obtain ⟨x, hxK, ⟨q, hq, rfl⟩, q', hq', he⟩ := isPreconnected_closed_iff.mp hK _ _ hS' hT'
    (fun x hx ↦ by
      obtain ⟨q, hq, rfl⟩ := hKX hx
      exact (hST q hq).imp (fun h ↦ ⟨q, ⟨hq, h⟩, rfl⟩) fun h ↦ ⟨q, ⟨hq, h⟩, rfl⟩)
    ⟨_, haK, a, ⟨ha, haS⟩, rfl⟩ ⟨_, hbK, b, ⟨hb, hbT⟩, rfl⟩
  exact hd q hq.1 q' hq'.1 hq.2 hq'.2 he.symm hxK

/-- A preconnected set that meets two legs with their arms contains the vertex. -/
theorem vertex_mem [TotallyDisconnectedSpace C] (hK : IsPreconnected K) (hKX : K ⊆ 𝒜.carrier)
    {q q' : W × ℝ × ℝ} (hq : q ∈ 𝒜.P) (hq' : q' ∈ 𝒜.P) (hqK : 𝒜.Φ q ∈ K) (hqK' : 𝒜.Φ q' ∈ K)
    (hne : 𝒜.π q.1 ≠ 𝒜.π q'.1) (w : W) : 𝒜.Φ (w, 0, 0) ∈ K := by
  obtain ⟨V, hV, hqV, hqV'⟩ := exists_isClopen_of_totally_separated hne
  have hc : Continuous fun p : W × ℝ × ℝ ↦ 𝒜.π p.1 := 𝒜.continuous_π.comp continuous_fst
  by_contra hw
  refine split hK hKX (S := {p | 𝒜.π p.1 ∈ V}) (T := {p | 𝒜.π p.1 ∈ Vᶜ}) (hV.isClosed.preimage hc)
    (hV.compl.isClosed.preimage hc) (fun p _ ↦ em _) (fun p _ p' _ hp hp' he hpK ↦ hw ?_)
    hq hqV hqK hq' hqV' hqK'
  obtain ⟨-, -, h₃, h₄⟩ := 𝒜.Φ_eq_iff.mp he
  have hπ : 𝒜.π p.1 ≠ 𝒜.π p'.1 := fun h ↦ hp' (h ▸ hp)
  have h₃' := h₃.resolve_right hπ
  have h₄' := h₄.resolve_right fun h ↦ hπ (congrArg _ h)
  convert hpK using 1
  exact 𝒜.Φ_eq_iff.mpr ⟨h₃'.symm, h₄'.symm, Or.inl rfl, Or.inl rfl⟩

/-- A closed preconnected set contains with two points of a leg the points between them. -/
theorem leg_mem [TotallyDisconnectedSpace C] [TotallyDisconnectedSpace W] (hKc : IsClosed K)
    (hK : IsPreconnected K) (hKX : K ⊆ 𝒜.carrier) {w : W} {h₁ g h₂ : ℝ} (h0 : 0 ≤ h₁)
    (h₁g : h₁ < g) (hgh : g < h₂) (h1 : h₂ ≤ 1) (hK₁ : 𝒜.Φ (w, h₁, 0) ∈ K)
    (hK₂ : 𝒜.Φ (w, h₂, 0) ∈ K) : 𝒜.Φ (w, g, 0) ∈ K := by
  by_contra hg
  have hg0 : 0 < g := h0.trans_lt h₁g
  have hg1 : g < 1 := hgh.trans_le h1
  -- a neighbourhood of the point that misses `K`
  let M : Set (W × ℝ × ℝ) := 𝒜.P ∩ ({q | q.2.1 = g} ∩ 𝒜.Φ ⁻¹' K)
  have hM : IsCompact M := 𝒜.isCompact_P.inter_right
    ((isClosed_eq (by fun_prop) continuous_const).inter (hKc.preimage 𝒜.continuous_Φ))
  let N : Set (C × ℝ) := (fun q : W × ℝ × ℝ ↦ (𝒜.π q.1, q.2.2)) '' M
  have hN : IsClosed N := (hM.image ((𝒜.continuous_π.comp continuous_fst).prodMk
    (by fun_prop))).isClosed
  have hwN : (𝒜.π w, (0 : ℝ)) ∉ N := by
    rintro ⟨q, ⟨-, hqg, hqK⟩, he⟩
    obtain ⟨hπ, hr⟩ := Prod.mk.inj he
    refine hg ?_
    rw [show 𝒜.Φ (w, g, 0) = 𝒜.Φ q from 𝒜.Φ_eq_iff.mpr
      ⟨(show q.2.1 = g from hqg).symm, hr.symm, Or.inr hπ.symm, Or.inl rfl⟩]
    exact hqK
  obtain ⟨V₀, U₀, hV₀, hU₀, hwV₀, h0U₀, hVU⟩ :=
    isOpen_prod_iff.mp hN.isOpen_compl _ _ hwN
  obtain ⟨V, hV, hwV, hVV₀⟩ := exists_isClopen_mem_of_isOpen hV₀ hwV₀
  obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.mp hU₀ 0 h0U₀
  have hmiss {q : W × ℝ × ℝ} (hq : q ∈ 𝒜.P) (hqg : q.2.1 = g) (hqV : 𝒜.π q.1 ∈ V)
      (hr : q.2.2 < ε) : 𝒜.Φ q ∉ K := fun hqK ↦ by
    refine hVU (mk_mem_prod (hVV₀ hqV) (hεU ?_)) ⟨q, ⟨hq, hqg, hqK⟩, rfl⟩
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg (nonneg_of_mem hq)]
    exact hr
  -- a clopen set of arms that are far from the leg at the height `g`
  have hog : Continuous fun w' ↦ 𝒜.o w' g :=
    𝒜.continuous_o.comp (continuous_id.prodMk continuous_const)
  obtain ⟨Q, hQ, hQ₁, hQ₂⟩ := exists_clopen_of_closed_subset_open
    (Z := {w' | ε ≤ 𝒜.o w' g}) (U := {w' | 0 < 𝒜.o w' g}) (isClosed_le continuous_const hog)
    (isOpen_lt continuous_const hog) fun w' hw' ↦ hε.trans_le hw'
  have hπc : Continuous fun p : W × ℝ × ℝ ↦ 𝒜.π p.1 := 𝒜.continuous_π.comp continuous_fst
  have hoc : Continuous fun p : W × ℝ × ℝ ↦ 𝒜.o p.1 p.2.1 :=
    𝒜.continuous_o.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))
  refine split hK hKX
    (S := {p | 𝒜.π p.1 ∈ V} ∩ ({p | g ≤ p.2.1} ∪ ({p | p.1 ∈ Q} ∩ {p | p.2.2 = 𝒜.o p.1 p.2.1})))
    (T := {p | 𝒜.π p.1 ∈ Vᶜ} ∪ ({p | p.2.1 ≤ g} ∩ ({p | p.2.2 = 0} ∪ {p | p.1 ∈ Qᶜ})))
    ?_ ?_ ?_ ?_ (a := (w, h₂, 0)) (b := (w, h₁, 0))
    (mem_P_zero ⟨(h0.trans h₁g.le).trans hgh.le, h1⟩) ⟨hwV, Or.inl hgh.le⟩ hK₂
    (mem_P_zero ⟨h0, (h₁g.trans hg1).le⟩) (Or.inr ⟨h₁g.le, Or.inl rfl⟩) hK₁
  · exact (hV.isClosed.preimage hπc).inter ((isClosed_le continuous_const (by fun_prop)).union
      ((hQ.isClosed.preimage continuous_fst).inter (isClosed_eq (by fun_prop) hoc)))
  · exact (hV.compl.isClosed.preimage hπc).union ((isClosed_le (by fun_prop)
      continuous_const).inter ((isClosed_eq (by fun_prop) continuous_const).union
      (hQ.compl.isClosed.preimage continuous_fst)))
  · intro p hp
    by_cases hpV : 𝒜.π p.1 ∈ V
    · rcases le_total g p.2.1 with h | h
      · exact Or.inl ⟨hpV, Or.inl h⟩
      · by_cases hpQ : p.1 ∈ Q
        · rcases hp.2 with hr | hr
          · exact Or.inr (Or.inr ⟨h, Or.inl hr⟩)
          · exact Or.inl ⟨hpV, Or.inr ⟨hpQ, hr⟩⟩
        · exact Or.inr (Or.inr ⟨h, Or.inr hpQ⟩)
    · exact Or.inr (Or.inl hpV)
  · rintro p hp p' hp' ⟨hpV, hpS⟩ hpT he hpK
    obtain ⟨e₁, e₂, e₃, e₄⟩ := 𝒜.Φ_eq_iff.mp he
    by_cases hgp : g ≤ p.2.1
    · have hπ : 𝒜.π p.1 = 𝒜.π p'.1 := e₃.resolve_left (hg0.trans_le hgp).ne'
      obtain ⟨hle, hr⟩ := hpT.resolve_left fun h ↦ h (hπ ▸ hpV)
      have hpg : p.2.1 = g := le_antisymm (e₁.trans_le hle) hgp
      refine hmiss hp hpg hpV ?_ hpK
      by_cases hr0 : p.2.2 = 0
      · exact hr0.trans_lt hε
      · have hw := e₄.resolve_left hr0
        have hQ' := hr.resolve_left fun h ↦ hr0 (e₂.trans h)
        rw [hp.2.resolve_left hr0, hpg]
        exact not_le.mp fun h ↦ hQ' (hw ▸ hQ₁ h)
    · obtain ⟨hpQ, hr⟩ := hpS.resolve_left hgp
      have hr0 : p.2.2 ≠ 0 := by
        rw [show p.2.2 = _ from hr]
        exact ((hQ₂ hpQ).trans_le (𝒜.anti _ (not_le.mp hgp).le)).ne'
      have hw := e₄.resolve_left hr0
      obtain ⟨-, h'⟩ := hpT.resolve_left fun h ↦ h (hw ▸ hpV)
      exact h'.elim (fun h ↦ hr0 (e₂.trans h)) fun h ↦ h (hw ▸ hpQ)

/-- A closed preconnected set that contains a point of an arm contains the points of the arm
between that point and any other point of the set. -/
theorem arm_mem [TotallyDisconnectedSpace W] (hKc : IsClosed K) (hK : IsPreconnected K)
    (hKX : K ⊆ 𝒜.carrier) {w : W} {h g : ℝ} (h0 : 0 ≤ h) (hhg : h < g) (hg : 0 < 𝒜.o w g)
    (hhK : 𝒜.Φ (w, h, 𝒜.o w h) ∈ K) {q : W × ℝ × ℝ} (hq : q ∈ 𝒜.P) (hqK : 𝒜.Φ q ∈ K)
    (hqw : q.1 ≠ w ∨ q.2.2 = 0 ∨ g ≤ q.2.1) : 𝒜.Φ (w, g, 𝒜.o w g) ∈ K := by
  by_contra hgK
  have hg1 : g < 1 := not_le.mp fun h' ↦ (𝒜.anti w h').not_gt ((𝒜.one w).trans_lt hg)
  have hog : Continuous fun w' ↦ 𝒜.o w' g :=
    𝒜.continuous_o.comp (continuous_id.prodMk continuous_const)
  have hΦ : Continuous fun w' ↦ 𝒜.Φ (w', g, 𝒜.o w' g) :=
    𝒜.continuous_Φ.comp (continuous_id.prodMk (continuous_const.prodMk hog))
  let U : Set W := {w' | 0 < 𝒜.o w' g} ∩ (fun w' ↦ 𝒜.Φ (w', g, 𝒜.o w' g)) ⁻¹' Kᶜ ∩
    {w' | w' = q.1 → q.1 = w}
  have hU : IsOpen U := by
    refine ((isOpen_lt continuous_const hog).inter (hKc.isOpen_compl.preimage hΦ)).inter ?_
    by_cases hqw' : q.1 = w
    · simp [hqw']
    · convert isOpen_compl_singleton (x := q.1) using 1
      ext w'
      simp [hqw']
  obtain ⟨V, hV, hwV, hVU⟩ := exists_isClopen_mem_of_isOpen hU
    (show w ∈ U from ⟨⟨hg, hgK⟩, fun h ↦ h.symm⟩)
  have hoc : Continuous fun p : W × ℝ × ℝ ↦ 𝒜.o p.1 p.2.1 :=
    𝒜.continuous_o.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))
  refine split hK hKX
    (S := {p | p.1 ∈ V} ∩ ({p | p.2.1 ≤ g} ∩ {p | p.2.2 = 𝒜.o p.1 p.2.1}))
    (T := {p | p.1 ∈ Vᶜ} ∪ ({p | g ≤ p.2.1} ∪ {p | p.2.2 = 0})) ?_ ?_ ?_ ?_
    (mem_P_o ⟨h0, (hhg.trans hg1).le⟩) ⟨hwV, hhg.le, rfl⟩ hhK hq ?_ hqK
  · exact (hV.isClosed.preimage continuous_fst).inter
      ((isClosed_le (by fun_prop) continuous_const).inter (isClosed_eq (by fun_prop) hoc))
  · exact (hV.compl.isClosed.preimage continuous_fst).union
      ((isClosed_le continuous_const (by fun_prop)).union
        (isClosed_eq (by fun_prop) continuous_const))
  · intro p hp
    by_cases hpV : p.1 ∈ V
    · rcases le_total g p.2.1 with h | h
      · exact Or.inr (Or.inr (Or.inl h))
      · exact hp.2.symm.imp (fun hr ↦ ⟨hpV, h, hr⟩) fun hr ↦ Or.inr (Or.inr hr)
    · exact Or.inr (Or.inl hpV)
  · rintro p hp p' hp' ⟨hpV, hle, hr⟩ hpT he hpK
    obtain ⟨e₁, e₂, -, e₄⟩ := 𝒜.Φ_eq_iff.mp he
    have hr0 : p.2.2 ≠ 0 := by
      rw [show p.2.2 = _ from hr]
      exact ((hVU hpV).1.1.trans_le (𝒜.anti _ hle)).ne'
    have hw := e₄.resolve_left hr0
    have hpg : p.2.1 = g := le_antisymm hle (((hpT.resolve_left fun h ↦ h (hw ▸ hpV)).resolve_right
      fun h ↦ hr0 (e₂.trans h)).trans_eq e₁.symm)
    refine (hVU hpV).1.2 ?_
    convert hpK using 2
    exact Prod.ext rfl (Prod.ext hpg.symm (by rw [show p.2.2 = _ from hr, hpg]))
  · rcases hqw with h | h | h
    · exact Or.inl fun hqV ↦ h ((hVU hqV).2 rfl)
    · exact Or.inr (Or.inr h)
    · exact Or.inr (Or.inl h)

end Arms

end TopologyByExample.LegArms
