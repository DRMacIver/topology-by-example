/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TriadicSolenoid
import TopologyByExample.Theorems.TinyBundle043
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Regular
import Mathlib.Tactic

/-!
# Subcontinua of a solenoid with four cones

Consider the triadic solenoid together with the cones over the four sets of points whose first
coordinate is a fourth root of unity. Every nondegenerate subcontinuum of this space which does not
contain the solenoid is decomposable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.ConeSubcontinua

open TriadicSolenoid

/-! ### Criteria for decomposability -/

section Criteria

variable {E : Type*} [TopologicalSpace E] [T2Space E] {J : Set E}

omit [T2Space E] in
/-- A continuum which is cut by one point is decomposable. -/
public theorem not_indecomposable_of_cut (hJ : IsCompact J) (hc : IsPreconnected J) {g : E → ℝ}
    (hg : ContinuousOn g J) {c : ℝ} (hinj : ∀ x ∈ J, ∀ y ∈ J, g x = c → g y = c → x = y) {a b : E}
    (haJ : a ∈ J) (hbJ : b ∈ J) (ha : g a < c) (hb : c < g b) : ¬ IndecomposableSpace J := by
  have h1 : CompactSpace J := isCompact_iff_compactSpace.1 hJ
  have h2 : PreconnectedSpace J := isPreconnected_iff_preconnectedSpace.1 hc
  let G (x : J) : ℝ := g x
  have hG : Continuous G := continuousOn_iff_continuous_domRestrict.1 hg
  obtain ⟨m, hm⟩ : ∃ m, G m = c :=
    mem_range_of_exists_le_of_exists_ge hG ⟨⟨a, haJ⟩, ha.le⟩ ⟨⟨b, hbJ⟩, hb.le⟩
  have hGc (x y : J) (hx : G x = c) (hy : G y = c) : x = y :=
    Subtype.ext (hinj x x.property y y.property hx hy)
  have key {p : J → Prop} [DecidablePred p] (hp : Continuous fun x ↦ if p x then x else m)
      (hpm : p m) : IsPreconnected {x | p x} := by
    convert! isPreconnected_range hp using 1
    ext x
    constructor
    · intro hx
      exact ⟨x, ite_eq_left hx⟩
    · rintro ⟨y, rfl⟩
      by_cases hy : p y
      · simp only [hy, ite_true]
        exact hy
      · simp only [hy, ite_false]
        exact hpm
  intro h
  rcases h {x | G x ≤ c} {x | c ≤ G x} (isClosed_le hG continuous_const).isCompact
    (key (continuous_id.if_le continuous_const hG continuous_const fun x hx ↦ hGc _ _ hx hm) hm.le)
    (isClosed_le continuous_const hG).isCompact
    (key (continuous_id.if_le continuous_const continuous_const hG
      fun x hx ↦ hGc _ _ hx.symm hm) hm.ge)
    (eq_univ_of_forall fun x ↦ le_total (G x) c) with h3 | h3
  · exact absurd (h3 ▸ mem_univ (⟨b, hbJ⟩ : J) : _ ∈ {x | G x ≤ c}) (not_le.2 hb)
  · exact absurd (h3 ▸ mem_univ (⟨a, haJ⟩ : J) : _ ∈ {x | c ≤ G x}) (not_le.2 ha)

omit [T2Space E] in
/-- A continuum with a continuous injective real function is decomposable. -/
public theorem not_indecomposable_of_injOn (hJ : IsCompact J) (hc : IsPreconnected J)
    (hn : J.Nontrivial) {g : E → ℝ} (hg : ContinuousOn g J) (hinj : InjOn g J) :
    ¬ IndecomposableSpace J := by
  obtain ⟨x, hx, y, hy, hxy⟩ := hn
  rcases (hinj.ne hx hy hxy).lt_or_gt with h | h
  · obtain ⟨c, h1, h2⟩ := exists_between h
    exact not_indecomposable_of_cut hJ hc hg (fun a ha b hb h3 h4 ↦ hinj ha hb (h3.trans h4.symm))
      hx hy h1 h2
  · obtain ⟨c, h1, h2⟩ := exists_between h
    exact not_indecomposable_of_cut hJ hc hg (fun a ha b hb h3 h4 ↦ hinj ha hb (h3.trans h4.symm))
      hy hx h1 h2

/-- A continuum which has a proper subcontinuum with interior points is decomposable. -/
public theorem not_indecomposable_of_interior (hJ : IsCompact J) (hc : IsPreconnected J)
    {F O : Set E} (hF : IsCompact F)
    (hFc : IsPreconnected F) (hFJ : F ⊆ J) {x : E} (hx : x ∈ J) (hxF : x ∉ F) (hO : IsOpen O)
    (hOF : O ∩ J ⊆ F) (hne : (O ∩ J).Nonempty) : ¬ IndecomposableSpace J := by
  intro h
  have h1 : CompactSpace J := isCompact_iff_compactSpace.1 hJ
  have : PreconnectedSpace J := isPreconnected_iff_preconnectedSpace.1 hc
  have h2 : IsCompact (Subtype.val ⁻¹' F : Set J) :=
    (hF.isClosed.preimage continuous_subtypeVal).isCompact
  have h3 : IsPreconnected (Subtype.val ⁻¹' F : Set J) := by
    refine IsInducing.subtypeVal.isPreconnected_image.1 ?_
    rwa [Subtype.image_preimage_coe, inter_eq_right.2 hFJ]
  have h4 := h.interior_eq_empty h2 h3 fun h4 ↦ hxF (h4 ▸ mem_univ (⟨x, hx⟩ : J) :)
  obtain ⟨y, hyO, hyJ⟩ := hne
  have h5 : (⟨y, hyJ⟩ : J) ∈ interior (Subtype.val ⁻¹' F : Set J) :=
    mem_interior.2 ⟨Subtype.val ⁻¹' O, fun z hz ↦ hOF ⟨hz, z.property⟩,
      hO.preimage continuous_subtypeVal, hyO⟩
  rw [h4] at h5
  exact h5

end Criteria

/-! ### The cones -/

/-- The point of height `h` on the segment from the point `z` of the solenoid to the vertex which
belongs to its first coordinate. -/
@[expose] public noncomputable def leg (z : Solenoid) (h : ℝ) : (ℕ → ℂ) × ℂ :=
  (fun n ↦ (1 - h : ℂ) * z.val n, h * z.val 0)

public theorem continuous_leg : Continuous fun p : Solenoid × ℝ ↦ leg p.1 p.2 := by
  have h (n : ℕ) : Continuous fun p : Solenoid × ℝ ↦ (p.1.val n : ℂ) :=
    continuous_subtypeVal.comp ((continuous_apply n).comp (continuous_subtypeVal.comp
      continuous_fst))
  refine (continuous_pi fun n ↦ ?_).prodMk ?_
  · exact (by fun_prop : Continuous fun p : Solenoid × ℝ ↦ (1 - p.2 : ℂ)).mul (h n)
  · exact (by fun_prop : Continuous fun p : Solenoid × ℝ ↦ (p.2 : ℂ)).mul (h 0)

/-- The points of the solenoid which are joined to a vertex. -/
@[expose] public def Base : Set Solenoid := {z | z.val 0 ^ 4 = 1}

/-- The pairs which stand for the points of the space. -/
@[expose] public def Params : Set (Solenoid × ℝ) :=
  {p | p.2 ∈ Icc (0 : ℝ) 1 ∧ (p.2 = 0 ∨ p.1 ∈ Base)}

/-- The solenoid with four cones. -/
@[expose] public noncomputable def Coned : Set ((ℕ → ℂ) × ℂ) :=
  (fun p : Solenoid × ℝ ↦ leg p.1 p.2) '' Params

private theorem continuous_val (n : ℕ) : Continuous fun z : Solenoid ↦ z.val n :=
  (continuous_apply n).comp continuous_subtypeVal

private theorem isClosed_base : IsClosed Base :=
  isClosed_eq ((continuous_val 0).pow 4) continuous_const

private theorem isCompact_params : IsCompact Params := by
  refine (isCompact_univ.prod (isCompact_Icc (a := (0 : ℝ)) (b := 1))).of_isClosed_subset ?_
    fun p hp ↦ ⟨mem_univ _, hp.1⟩
  exact (isClosed_Icc.preimage continuous_snd).inter
    ((isClosed_eq continuous_snd continuous_const).union (isClosed_base.preimage continuous_fst))

public theorem isCompact_coned : IsCompact Coned := isCompact_params.image continuous_leg

/-- The image of a closed set of parameters is closed. -/
private theorem isClosed_image {S : Set (Solenoid × ℝ)} (hS : IsClosed S) (h : S ⊆ Params) :
    IsClosed ((fun p : Solenoid × ℝ ↦ leg p.1 p.2) '' S) :=
  ((isCompact_params.of_isClosed_subset hS h).image continuous_leg).isClosed

public theorem norm_leg (z : Solenoid) {h : ℝ} (h0 : 0 ≤ h) : ‖(leg z h).2‖ = h := by
  simp [leg, abs_of_nonneg h0]

/-- The parameters are determined by the point, except at the vertices. -/
public theorem leg_injective {z z' : Solenoid} {h h' : ℝ} (h0 : 0 ≤ h) (h0' : 0 ≤ h')
    (he : leg z h = leg z' h') : h = h' ∧ (h < 1 → z = z') := by
  have h1 : h = h' := by rw [← norm_leg z h0, he, norm_leg z' h0']
  subst h1
  refine ⟨rfl, fun h2 ↦ Subtype.ext (funext fun n ↦ Circle.ext ?_)⟩
  have h3 : (1 - h : ℂ) * z.val n = (1 - h : ℂ) * z'.val n := congrFun (congrArg Prod.fst he) n
  refine mul_left_cancel₀ ?_ h3
  exact_mod_cast (sub_pos.2 h2).ne'

/-- The vertices are determined by the first coordinates. -/
private theorem leg_one {z z' : Solenoid} (h : z.val 0 = z'.val 0) : leg z 1 = leg z' 1 := by
  simp [leg, h]

private theorem totallyDisconnected_base : TotallyDisconnectedSpace Base := by
  refine totallyDisconnectedSpace_subtype_iff.2 fun t ht hc ↦ ?_
  have h1 : ((fun z : Solenoid ↦ z.val 0) '' t).Subsingleton := by
    by_contra h1
    refine (hc.image _ (continuous_val 0).continuousOn).infinite_of_nontrivial
      (not_subsingleton_iff.1 h1) ?_
    have h2 : (({1, -1, Complex.I, -Complex.I} : Set ℂ)).Finite := by simp
    refine (h2.preimage (f := fun w : Circle ↦ (w : ℂ)) Circle.coe_injective.injOn).subset ?_
    rintro _ ⟨z, hz, rfl⟩
    have h3 : (z.val 0 : ℂ) ^ 4 = 1 := by exact_mod_cast congrArg (fun a : Circle ↦ (a : ℂ)) (ht hz)
    have h4 : ((z.val 0 : ℂ) - 1) * ((z.val 0 + 1) * ((z.val 0 - Complex.I) *
        (z.val 0 + Complex.I))) = 0 := by
      linear_combination h3 + (1 - (z.val 0 : ℂ) ^ 2) * Complex.I_sq
    change (z.val 0 : ℂ) = 1 ∨ (z.val 0 : ℂ) = -1 ∨ (z.val 0 : ℂ) = _ ∨ (z.val 0 : ℂ) = _
    simpa only [mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg] using h4
  rcases t.eq_empty_or_nonempty with rfl | ⟨z, hz⟩
  · exact subsingleton_empty
  · exact isTotallyDisconnected (z.val 0) t (fun y hy ↦ h1 (mem_image_of_mem _ hy)
      (mem_image_of_mem _ hz)) hc

/-- Points of the base have small neighbourhoods which are relatively open and closed. -/
private theorem exists_clopen {z : Solenoid} (hz : z ∈ Base) {O : Set Solenoid} (hO : IsOpen O)
    (hzO : z ∈ O) : ∃ N ⊆ Base ∩ O, z ∈ N ∧ IsClosed N ∧ IsClosed (Base \ N) := by
  have := totallyDisconnected_base
  have : CompactSpace Base := isCompact_iff_compactSpace.1 isClosed_base.isCompact
  obtain ⟨V, hV, hzV, hVO⟩ := exists_isClopen_mem_of_isOpen
    (hO.preimage (continuous_subtypeVal (p := (· ∈ Base)))) (x := ⟨z, hz⟩) hzO
  refine ⟨Subtype.val '' V, ?_, ⟨_, hzV, rfl⟩,
    isClosed_base.isClosedEmbedding_subtypeVal.isClosedMap _ hV.1, ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    exact ⟨y.property, hVO hy⟩
  · convert! isClosed_base.isClosedEmbedding_subtypeVal.isClosedMap _ hV.compl.1 using 1
    ext y
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨⟨y, h1⟩, fun h3 ↦ h2 ⟨_, h3, rfl⟩, rfl⟩
    · rintro ⟨y, h1, rfl⟩
      refine ⟨y.property, ?_⟩
      rintro ⟨w, h2, h3⟩
      exact h1 (Subtype.ext h3 ▸ h2)

variable {J : Set ((ℕ → ℂ) × ℂ)}

/-- A continuum which has a gap below and a gap above a point of a leg lies in this leg. -/
private theorem subset_leg (hJ : IsClosed J) (hc : IsPreconnected J) (hJC : J ⊆ Coned)
    {z : Solenoid} (hz : z ∈ Base) {a h b : ℝ} (h0 : 0 ≤ a) (hah : a < h) (hhb : h < b)
    (hb : b ≤ 1) (h1 : leg z a ∉ J) (h2 : leg z h ∈ J) (h3 : leg z b ∉ J) :
    J ⊆ leg z '' Icc 0 1 := by
  have hcl (r : ℝ) : Continuous fun z ↦ leg z r :=
    continuous_leg.comp (by fun_prop : Continuous fun z : Solenoid ↦ (z, r))
  have key {O : Set Solenoid} (hO : IsOpen O) (hzO : z ∈ O) :
      ∀ x ∈ J, ∃ z' ∈ O, ∃ h' ∈ Ioo a b, x = leg z' h' := by
    obtain ⟨N, hN, hzN, hNc, hNc'⟩ := exists_clopen hz (hO.inter
      ((hJ.preimage (hcl a)).isOpen_compl.inter (hJ.preimage (hcl b)).isOpen_compl))
      ⟨hzO, h1, h3⟩
    let S₁ : Set (Solenoid × ℝ) := N ×ˢ Icc a b
    let S₂ : Set (Solenoid × ℝ) := Params ∩ ({p | p.2 ≤ a} ∪ ({p | b ≤ p.2} ∪
      (Base \ N) ×ˢ univ))
    have hS₁ : IsClosed S₁ := hNc.prod isClosed_Icc
    have hS₂ : IsClosed S₂ := isCompact_params.isClosed.inter
      ((isClosed_le continuous_snd continuous_const).union
        ((isClosed_le continuous_const continuous_snd).union (hNc'.prod isClosed_univ)))
    have hS₁' : S₁ ⊆ Params := fun p hp ↦
      ⟨⟨h0.trans hp.2.1, hp.2.2.trans hb⟩, Or.inr (hN hp.1).1⟩
    have h4 : J ⊆ (fun p : Solenoid × ℝ ↦ leg p.1 p.2) '' S₁ := by
      refine (isPreconnected_iff_subset_of_disjoint_closed.1 hc _ _ (isClosed_image hS₁ hS₁')
        (isClosed_image hS₂ inter_subset_left) ?_ ?_).resolve_right ?_
      · intro x hx
        obtain ⟨p, hp, rfl⟩ := hJC hx
        by_cases h5 : p ∈ S₁
        · exact Or.inl ⟨p, h5, rfl⟩
        refine Or.inr ⟨p, ⟨hp, ?_⟩, rfl⟩
        by_cases h6 : p.2 ≤ a
        · exact Or.inl h6
        by_cases h7 : b ≤ p.2
        · exact Or.inr (Or.inl h7)
        push Not at h6 h7
        refine Or.inr (Or.inr ⟨⟨?_, fun h8 ↦ h5 ⟨h8, h6.le, h7.le⟩⟩, mem_univ _⟩)
        exact hp.2.resolve_left (h0.trans_lt h6).ne'
      · refine eq_empty_of_forall_notMem ?_
        rintro x ⟨hx, ⟨p, hp, rfl⟩, ⟨q, hq, hpq⟩⟩
        obtain ⟨h5, h6⟩ := leg_injective hq.1.1.1 (hS₁' hp).1.1 hpq
        rcases hp.2.1.eq_or_lt with h7 | h7
        · exact (hN hp.1).2.2.1 (h7 ▸ hx)
        rcases hp.2.2.eq_or_lt with h8 | h8
        · exact (hN hp.1).2.2.2 (h8 ▸ hx)
        rcases hq.2 with h9 | h9 | h9
        · exact (h5 ▸ h7).not_ge h9
        · exact (h5 ▸ h8).not_ge h9
        · exact h9.1.2 (h6 (h5 ▸ h8.trans_le hb) ▸ hp.1)
      · intro h5
        obtain ⟨q, hq, hqz⟩ := h5 h2
        obtain ⟨h5, h6⟩ := leg_injective hq.1.1.1 (h0.trans hah.le) hqz
        rcases hq.2 with h9 | h9 | h9
        · exact (h5 ▸ hah).not_ge h9
        · exact (h5 ▸ hhb).not_ge h9
        · exact h9.1.2 (h6 (h5 ▸ hhb.trans_le hb) ▸ hzN)
    intro x hx
    obtain ⟨p, hp, rfl⟩ := h4 hx
    refine ⟨p.1, (hN hp.1).2.1, p.2, ⟨hp.2.1.lt_of_ne ?_, hp.2.2.lt_of_ne ?_⟩, rfl⟩
    · intro h7
      exact (hN hp.1).2.2.1 (h7 ▸ hx)
    · intro h7
      exact (hN hp.1).2.2.2 (h7 ▸ hx)
  intro x hx
  obtain ⟨z', -, h', hh', rfl⟩ := key isOpen_univ (mem_univ z) x hx
  by_cases h4 : z' = z
  · exact ⟨h', ⟨h0.trans hh'.1.le, hh'.2.le.trans hb⟩, by rw [h4]⟩
  · obtain ⟨y, hy, s, hs, h5⟩ := key isOpen_compl_singleton (Ne.symm h4 : z ∈ ({z'}ᶜ : Set _)) _ hx
    exact (hy ((leg_injective (h0.trans hh'.1.le) (h0.trans hs.1.le) h5).2
      (hh'.2.trans_le hb)).symm).elim

/-- The map which lowers the points of the legs to height `t`. -/
private noncomputable def push (t : ℝ) (x : (ℕ → ℂ) × ℂ) : (ℕ → ℂ) × ℂ :=
  (fun n ↦ ((1 - t) / (1 - ‖x.2‖) : ℝ) * x.1 n, (t / ‖x.2‖ : ℝ) * x.2)

private theorem push_leg (t : ℝ) (z : Solenoid) {h : ℝ} (h0 : 0 < h) (h1 : h < 1) :
    push t (leg z h) = leg z t := by
  have h2 : (1 - h : ℂ) ≠ 0 := by exact_mod_cast (sub_pos.2 h1).ne'
  have h3 : (h : ℂ) ≠ 0 := by exact_mod_cast h0.ne'
  rw [push, norm_leg z h0.le]
  refine Prod.ext (funext fun n ↦ ?_) ?_
  · simp only [leg]
    push_cast
    field_simp
  · simp only [leg]
    push_cast
    field_simp

/-- A subcontinuum with a gap above a point of a leg is decomposable. -/
private theorem case_gap (hJ : IsCompact J) (hc : IsPreconnected J) (hJC : J ⊆ Coned)
    (hleg : ∀ z, ¬ J ⊆ leg z '' Icc 0 1) {z : Solenoid} (hz : z ∈ Base) {h b : ℝ} (h0 : 0 < h)
    (hhb : h < b) (hb : b ≤ 1) (h2 : leg z h ∈ J) (h3 : leg z b ∉ J) :
    ¬ IndecomposableSpace J := by
  have hcl (r : ℝ) : Continuous fun z ↦ leg z r :=
    continuous_leg.comp (by fun_prop : Continuous fun z : Solenoid ↦ (z, r))
  obtain ⟨N, hN, hzN, hNc, hNc'⟩ := exists_clopen hz
    (hJ.isClosed.preimage (hcl b)).isOpen_compl h3
  have hdown {z' : Solenoid} (hz' : z' ∈ N) {s r : ℝ} (hs : 0 ≤ s) (hsr : s ≤ r) (hr : r ≤ b)
      (hrJ : leg z' r ∈ J) : leg z' s ∈ J := by
    by_contra h4
    refine hleg z' (subset_leg hJ.isClosed hc hJC (hN hz').1 hs (hsr.lt_of_ne ?_) (hr.lt_of_ne ?_)
      hb h4 hrJ (hN hz').2)
    · rintro rfl
      exact h4 hrJ
    · rintro rfl
      exact (hN hz').2 hrJ
  let t : ℝ := h / 2
  have ht : 0 < t := half_pos h0
  have hth : t < h := half_lt_self h0
  let S₁ : Set (Solenoid × ℝ) := N ×ˢ Icc t b
  let S₂ : Set (Solenoid × ℝ) := Params ∩ ({p | p.2 ≤ t} ∪ ({p | b ≤ p.2} ∪ (Base \ N) ×ˢ univ))
  have hS₁ : IsClosed S₁ := hNc.prod isClosed_Icc
  have hS₂ : IsClosed S₂ := isCompact_params.isClosed.inter
    ((isClosed_le continuous_snd continuous_const).union
      ((isClosed_le continuous_const continuous_snd).union (hNc'.prod isClosed_univ)))
  have hS₁' : S₁ ⊆ Params := fun p hp ↦
    ⟨⟨ht.le.trans hp.2.1, hp.2.2.trans hb⟩, Or.inr (hN hp.1).1⟩
  let P : Set ((ℕ → ℂ) × ℂ) := J ∩ (fun p : Solenoid × ℝ ↦ leg p.1 p.2) '' S₁
  let F : Set ((ℕ → ℂ) × ℂ) := J ∩ (fun p : Solenoid × ℝ ↦ leg p.1 p.2) '' S₂
  have hP : IsClosed P := hJ.isClosed.inter (isClosed_image hS₁ hS₁')
  have hF : IsClosed F := hJ.isClosed.inter (isClosed_image hS₂ inter_subset_left)
  have hPp {x} (hx : x ∈ P) : ∃ z' ∈ N, ∃ s, t ≤ s ∧ s < b ∧ x = leg z' s := by
    obtain ⟨hx, p, hp, rfl⟩ := hx
    refine ⟨p.1, hp.1, p.2, hp.2.1, hp.2.2.lt_of_ne ?_, rfl⟩
    intro h4
    exact (hN hp.1).2 (h4 ▸ hx)
  have hJFP : J = F ∪ P := by
    refine subset_antisymm (fun x hx ↦ ?_) (union_subset inter_subset_left inter_subset_left)
    obtain ⟨p, hp, rfl⟩ := hJC hx
    by_cases h5 : p ∈ S₁
    · exact Or.inr ⟨hx, p, h5, rfl⟩
    refine Or.inl ⟨hx, p, ⟨hp, ?_⟩, rfl⟩
    by_cases h6 : p.2 ≤ t
    · exact Or.inl h6
    by_cases h7 : b ≤ p.2
    · exact Or.inr (Or.inl h7)
    push Not at h6 h7
    refine Or.inr (Or.inr ⟨⟨?_, fun h8 ↦ h5 ⟨h8, h6.le, h7.le⟩⟩, mem_univ _⟩)
    exact hp.2.resolve_left (ht.trans h6).ne'
  -- points of `F` on the given legs are low
  have hlow {z' : Solenoid} (hz' : z' ∈ N) {s : ℝ} (hs : 0 ≤ s) (hsb : s < b)
      (h4 : leg z' s ∈ F) : s ≤ t := by
    obtain ⟨-, q, hq, hqz⟩ := h4
    obtain ⟨h5, h6⟩ := leg_injective hq.1.1.1 hs hqz
    rcases hq.2 with h9 | h9 | h9
    · exact h5 ▸ h9
    · exact ((h5 ▸ hsb).not_ge h9).elim
    · exact (h9.1.2 (h6 (h5 ▸ hsb.trans_le hb) ▸ hz')).elim
  have hpushP {z' : Solenoid} {s : ℝ} (hs : t ≤ s) (hsb : s < b) :
      push t (leg z' s) = leg z' t := push_leg t z' (ht.trans_le hs) (hsb.trans_le hb)
  classical
  let ρ (x : (ℕ → ℂ) × ℂ) : (ℕ → ℂ) × ℂ := if x ∈ P then push t x else x
  have hρP : EqOn ρ (push t) P := fun x hx ↦ ite_eq_left hx
  have hρF : EqOn ρ id F := by
    intro x hx
    by_cases h4 : x ∈ P
    · obtain ⟨z', hz', s, hs, hsb, rfl⟩ := hPp h4
      have h5 : s = t := (hlow hz' (ht.le.trans hs) hsb hx).antisymm hs
      rw [hρP h4, hpushP hs hsb, h5]
      rfl
    · exact ite_eq_right h4
  have hpush : ContinuousOn (push t) P := by
    have h4 : ∀ x ∈ P, ‖x.2‖ ≠ 0 ∧ 1 - ‖x.2‖ ≠ 0 := by
      intro x hx
      obtain ⟨z', hz', s, hs, hsb, rfl⟩ := hPp hx
      rw [norm_leg z' (ht.le.trans hs)]
      exact ⟨(ht.trans_le hs).ne', (sub_pos.2 (hsb.trans_le hb)).ne'⟩
    refine ContinuousOn.prodMk (continuousOn_pi.2 fun n ↦ ContinuousOn.mul ?_ (by fun_prop))
      (ContinuousOn.mul ?_ (by fun_prop))
    · exact Complex.continuous_ofReal.comp_continuousOn
        (continuousOn_const.div (by fun_prop) fun x hx ↦ (h4 x hx).2)
    · exact Complex.continuous_ofReal.comp_continuousOn
        (continuousOn_const.div (by fun_prop) fun x hx ↦ (h4 x hx).1)
  have hρ : ContinuousOn ρ J := by
    rw [hJFP]
    exact (continuousOn_id.congr hρF).union_of_isClosed (hpush.congr hρP) hF hP
  have hFρ : F = ρ '' J := by
    refine subset_antisymm (fun x hx ↦ ⟨x, hx.1, hρF hx⟩) ?_
    rintro _ ⟨x, hx, rfl⟩
    rw [hJFP] at hx
    rcases hx with hx | hx
    · rw [hρF hx]
      exact hx
    · obtain ⟨z', hz', s, hs, hsb, rfl⟩ := hPp hx
      rw [hρP hx, hpushP hs hsb]
      exact ⟨hdown hz' ht.le hs hsb.le hx.1, (z', t),
        ⟨⟨⟨ht.le, (hth.trans hhb).le.trans hb⟩, Or.inr (hN hz').1⟩, Or.inl (le_refl t)⟩, rfl⟩
  refine not_indecomposable_of_interior hJ hc (hJ.of_isClosed_subset hF inter_subset_left)
    (hFρ ▸ hc.image _ hρ) inter_subset_left h2
    (fun h4 ↦ hth.not_ge (hlow hzN h0.le hhb h4)) hP.isOpen_compl ?_ ⟨leg z (t / 2), ?_, ?_⟩
  · rintro x ⟨h4, h5⟩
    exact (hJFP ▸ h5 : x ∈ F ∪ P).resolve_right h4
  · intro h4
    obtain ⟨z', hz', s, hs, hsb, h5⟩ := hPp h4
    have h6 := (leg_injective (half_pos ht).le (ht.le.trans hs) h5).1
    linarith
  · exact hdown hzN (half_pos ht).le (by linarith) hhb.le h2

/-- A subcontinuum without gaps above points of legs is decomposable. -/
private theorem case_star (hJ : IsCompact J) (hc : IsPreconnected J) (hn : J.Nontrivial)
    (hJC : J ⊆ Coned)
    (hup : ∀ z ∈ Base, ∀ h b : ℝ, 0 < h → h < b → b ≤ 1 → leg z h ∈ J → leg z b ∈ J)
    {z : Solenoid} (hz : z ∈ Base) {h : ℝ} (h0 : 0 < h) (h1 : h ≤ 1) (h2 : leg z h ∈ J) :
    ¬ IndecomposableSpace J := by
  have hu : leg z 1 ∈ J := by
    rcases h1.eq_or_lt with rfl | h3
    · exact h2
    · exact hup z hz h 1 h0 h3 le_rfl h2
  obtain ⟨x, hx, hxu⟩ := hn.exists_ne (leg z 1)
  obtain ⟨t, ht0, ht1, hxt⟩ : ∃ t : ℝ, 0 < t ∧ t < 1 ∧
      ∀ z' s, t ≤ s → z'.val 0 = z.val 0 → x ≠ leg z' s := by
    obtain ⟨p, hp, rfl⟩ := hJC hx
    rcases hp.1.2.eq_or_lt with h3 | h3
    · refine ⟨1 / 2, by norm_num, by norm_num, fun z' s hs hz' he ↦ hxu ?_⟩
      have h4 := (leg_injective hp.1.1 (by linarith) he).1
      refine he.trans ?_
      rw [← h4, h3]
      exact leg_one hz'
    · obtain ⟨t, h4, h5⟩ := exists_between h3
      exact ⟨t, hp.1.1.trans_lt h4, h5, fun z' s hs _ he ↦
        (h4.trans_le hs).ne (leg_injective hp.1.1 (hp.1.1.trans (h4.le.trans hs)) he).1⟩
  let S : Set (Solenoid × ℝ) := Params ∩ {p | t ≤ p.2 ∧ p.1.val 0 = z.val 0}
  have hS : IsClosed S := isCompact_params.isClosed.inter
    ((isClosed_le continuous_const continuous_snd).inter
      (isClosed_eq ((continuous_val 0).comp continuous_fst) continuous_const))
  let F : Set ((ℕ → ℂ) × ℂ) := J ∩ (fun p : Solenoid × ℝ ↦ leg p.1 p.2) '' S
  have hF : IsClosed F := hJ.isClosed.inter (isClosed_image hS inter_subset_left)
  have huF : leg z 1 ∈ F :=
    ⟨hu, (z, 1), ⟨⟨⟨zero_le_one, le_rfl⟩, Or.inr hz⟩, ht1.le, rfl⟩, rfl⟩
  have hFc : IsPreconnected F := by
    refine isPreconnected_of_forall (leg z 1) ?_
    rintro _ ⟨hy, ⟨z', s⟩, ⟨⟨hs, hz'⟩, hts, hzz⟩, rfl⟩
    have hz' : z' ∈ Base := hz'.resolve_left (ht0.trans_le hts).ne'
    have hts : t ≤ s := hts
    refine ⟨leg z' '' Icc s 1, ?_, ⟨1, ⟨hs.2, le_rfl⟩, leg_one hzz⟩, ⟨s, ⟨le_rfl, hs.2⟩, rfl⟩,
      isPreconnected_Icc.image _ (continuous_leg.comp
        (by fun_prop : Continuous fun r : ℝ ↦ (z', r))).continuousOn⟩
    rintro _ ⟨r, hr, rfl⟩
    refine ⟨?_, (z', r), ⟨⟨⟨hs.1.trans hr.1, hr.2⟩, Or.inr hz'⟩, hts.trans hr.1, hzz⟩, rfl⟩
    rcases hr.1.eq_or_lt with rfl | h3
    · exact hy
    · exact hup z' hz' s r (ht0.trans_le hts) h3 hr.2 hy
  refine not_indecomposable_of_interior hJ hc (hJ.of_isClosed_subset hF inter_subset_left) hFc
    inter_subset_left hx (fun ⟨_, p, hp, hpx⟩ ↦ hxt p.1 p.2 hp.2.1 hp.2.2 hpx.symm)
    (O := {y | t < (y.2 * (z.val 0 : ℂ)⁻¹).re}) (isOpen_lt continuous_const (by fun_prop)) ?_
    ⟨leg z 1, ?_, hu⟩
  · rintro y ⟨hy, hyJ⟩
    obtain ⟨p, hp, rfl⟩ := hJC hyJ
    have h3 : t < ((p.2 : ℂ) * p.1.val 0 * (z.val 0 : ℂ)⁻¹).re := hy
    rw [mul_assoc, Complex.re_ofReal_mul] at h3
    have h4 : p.2 ≠ 0 := by
      rintro h4
      rw [h4, zero_mul] at h3
      exact h3.not_gt ht0
    have h5 : ‖(p.1.val 0 : ℂ) * (z.val 0 : ℂ)⁻¹‖ = 1 := by simp
    have h6 := (Complex.re_le_norm ((p.1.val 0 : ℂ) * (z.val 0 : ℂ)⁻¹)).trans_eq h5
    refine ⟨hyJ, p, ⟨hp, ?_, ?_⟩, rfl⟩
    · exact h3.le.trans (mul_le_of_le_one_right hp.1.1 h6)
    · -- the quotient is a fourth root of unity with positive real part
      let w : Circle := p.1.val 0 / z.val 0
      have h7 : 0 < (w : ℂ).re := by
        refine pos_of_mul_pos_right (ht0.trans ?_) hp.1.1
        change t < p.2 * (((p.1.val 0 / z.val 0 : Circle) : ℂ)).re
        rwa [Circle.coe_div, div_eq_mul_inv]
      have h8 : w ^ 4 = 1 := by
        rw [div_pow, show p.1.val 0 ^ 4 = 1 from hp.2.resolve_left h4, show z.val 0 ^ 4 = 1 from hz,
          div_one]
      have h9 : (w : ℂ) ^ 4 = 1 := by exact_mod_cast congrArg (fun a : Circle ↦ (a : ℂ)) h8
      have h10 : ((w : ℂ) - 1) * ((w + 1) * ((w - Complex.I) * (w + Complex.I))) = 0 := by
        linear_combination h9 + (1 - (w : ℂ) ^ 2) * Complex.I_sq
      simp only [mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg] at h10
      rcases h10 with h10 | h10 | h10 | h10
      · exact div_eq_one.1 (Circle.ext h10 : w = 1)
      · rw [h10] at h7; norm_num at h7
      · rw [h10] at h7; norm_num at h7
      · rw [h10] at h7; norm_num at h7
  · change t < (((1 : ℝ) : ℂ) * z.val 0 * (z.val 0 : ℂ)⁻¹).re
    rw [mul_assoc, mul_inv_cancel₀ (Circle.coe_ne_zero _)]
    simpa using ht1

/-- A nondegenerate subcontinuum which does not contain the solenoid is decomposable. -/
public theorem not_indecomposable (hJ : IsCompact J) (hc : IsPreconnected J) (hn : J.Nontrivial)
    (hJC : J ⊆ Coned) (h : ∃ z, leg z 0 ∉ J) : ¬ IndecomposableSpace J := by
  by_cases h1 : ∃ z, J ⊆ leg z '' Icc 0 1
  · obtain ⟨z, h1⟩ := h1
    refine not_indecomposable_of_injOn hJ hc hn (g := fun x ↦ ‖x.2‖) (by fun_prop) ?_
    intro x hx y hy hxy
    obtain ⟨s, hs, rfl⟩ := h1 hx
    obtain ⟨r, hr, rfl⟩ := h1 hy
    simp only [norm_leg z hs.1, norm_leg z hr.1] at hxy
    rw [hxy]
  push Not at h1
  by_cases h2 : ∃ z ∈ Base, ∃ s b : ℝ, 0 < s ∧ s < b ∧ b ≤ 1 ∧ leg z s ∈ J ∧ leg z b ∉ J
  · obtain ⟨z, hz, s, b, h0, hsb, hb, h2, h3⟩ := h2
    exact case_gap hJ hc hJC h1 hz h0 hsb hb h2 h3
  push Not at h2
  by_cases h3 : ∃ z ∈ Base, ∃ s : ℝ, 0 < s ∧ s ≤ 1 ∧ leg z s ∈ J
  · obtain ⟨z, hz, s, h0, hs, h3⟩ := h3
    exact case_star hJ hc hn hJC h2 hz h0 hs h3
  push Not at h3
  -- the continuum lies in the solenoid
  have hcl : Continuous fun z ↦ leg z 0 :=
    continuous_leg.comp (by fun_prop : Continuous fun z : Solenoid ↦ (z, (0 : ℝ)))
  have hinj : Function.Injective fun z ↦ leg z 0 := fun z z' he ↦
    (leg_injective le_rfl le_rfl he).2 zero_lt_one
  have hemb : IsClosedEmbedding fun z ↦ leg z 0 := hcl.isClosedEmbedding hinj
  have hJr : J ⊆ range fun z ↦ leg z 0 := by
    intro x hx
    obtain ⟨p, hp, rfl⟩ := hJC hx
    have h4 : p.2 = 0 := by
      by_contra h4
      exact h3 p.1 (hp.2.resolve_left h4) p.2 (hp.1.1.lt_of_ne' h4) hp.1.2 hx
    exact ⟨p.1, by rw [← h4]⟩
  obtain ⟨z, hz⟩ := h
  have hK : (fun z ↦ leg z 0) '' ((fun z ↦ leg z 0) ⁻¹' J) = J := image_preimage_eq_of_subset hJr
  obtain ⟨g, hg, hgi⟩ := exists_injOn (hemb.isCompact_preimage hJ)
    (hemb.isInducing.isPreconnected_image.1 (hK.symm ▸ hc)) fun h4 ↦ hz (h4 ▸ mem_univ z :)
  have : Nonempty Solenoid := ⟨z⟩
  let r := Function.invFun fun z ↦ leg z 0
  have hr (z) : r (leg z 0) = z := Function.leftInverse_invFun hinj z
  have hrc : ContinuousOn r (range fun z ↦ leg z 0) := by
    refine hemb.isInducing.continuousOn_iff.2 (continuousOn_id.congr ?_)
    rintro _ ⟨z, rfl⟩
    exact congrArg (leg · 0) (hr z)
  have hrJ : MapsTo r J ((fun z ↦ leg z 0) ⁻¹' J) := by
    intro x hx
    obtain ⟨z, rfl⟩ := hJr hx
    change leg (r (leg z 0)) 0 ∈ J
    rwa [hr]
  refine not_indecomposable_of_injOn hJ hc hn (hg.comp (hrc.mono hJr) hrJ) ?_
  refine hgi.comp ?_ hrJ
  intro x hx y hy hxy
  obtain ⟨z, rfl⟩ := hJr hx
  obtain ⟨z', rfl⟩ := hJr hy
  simp only [hr] at hxy
  rw [hxy]

end TopologyByExample.OpenProblems.Resolved.ConeSubcontinua
