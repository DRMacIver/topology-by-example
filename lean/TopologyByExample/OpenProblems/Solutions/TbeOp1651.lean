/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Resolution of TBE-OP-1651

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Topology Set Filter Function TopologicalSpace

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1651

instance : Fact (0 < (1 : ℝ)) := ⟨one_pos⟩

abbrev T := AddCircle (1 : ℝ)
abbrev Y := (ℕ → T) × ℝ

/-- The one-parameter "solenoid" line `l(t)_n = t / 2^n mod 1`. -/
def l (t : ℝ) : ℕ → T := fun n => ((t / 2 ^ n : ℝ) : T)

def E (t : ℝ) : Y := (l t, Real.exp (-t))

def R : Set Y := E '' Ici 0

def Xs : Set Y := closure R

def shift (a : ℕ → T) : ℕ → T := fun n => a (n + 1)

def μY (p q : Y) : Y := (shift (p.1 + q.1), Real.sqrt (p.2 * q.2))

lemma continuous_coeT : Continuous (fun x : ℝ => (x : T)) := AddCircle.continuous_mk' 1

lemma continuous_l : Continuous l :=
  continuous_pi fun _ => continuous_coeT.comp (continuous_id.div_const _)

lemma continuous_E : Continuous E :=
  continuous_l.prodMk (Real.continuous_exp.comp continuous_neg)

lemma continuous_shift : Continuous shift :=
  continuous_pi fun n => continuous_apply (n + 1)

lemma continuous_μY : Continuous (uncurry μY) := by
  unfold μY
  refine Continuous.prodMk ?_ ?_
  · exact continuous_shift.comp ((continuous_fst.fst).add (continuous_snd.fst))
  · exact Real.continuous_sqrt.comp ((continuous_fst.snd).mul (continuous_snd.snd))

lemma μY_E (t u : ℝ) : μY (E t) (E u) = E ((t + u) / 2) := by
  unfold μY E
  ext n
  · simp only [shift, l, Pi.add_apply]
    rw [← AddCircle.coe_add]
    congr 1
    rw [pow_succ]
    field_simp
  · change Real.sqrt (Real.exp (-t) * Real.exp (-u)) = Real.exp (-((t + u) / 2))
    have h : Real.exp (-t) * Real.exp (-u) =
        Real.exp (-((t + u) / 2)) * Real.exp (-((t + u) / 2)) := by
      rw [← Real.exp_add, ← Real.exp_add]; congr 1; ring
    rw [h, Real.sqrt_mul_self (Real.exp_pos _).le]

lemma closure_R_subset : closure R ⊆ univ ×ˢ Icc (0 : ℝ) 1 := by
  apply closure_minimal _ (isClosed_univ.prod isClosed_Icc)
  rintro _ ⟨t, ht, rfl⟩
  refine ⟨trivial, (Real.exp_pos _).le, ?_⟩
  exact Real.exp_le_one_iff.mpr (by simpa using ht)

lemma isCompact_Xs : IsCompact Xs :=
  (isCompact_univ.prod isCompact_Icc).of_isClosed_subset isClosed_closure closure_R_subset

lemma isConnected_R : IsConnected R :=
  isConnected_Ici.image E continuous_E.continuousOn

/-- Points of the closure with positive height lie on the ray. -/
lemma mem_R_of_pos {x : Y} (hx : x ∈ closure R) (hpos : x.2 ≠ 0) : x ∈ R := by
  have h0 : 0 ≤ x.2 := (closure_R_subset hx).2.1
  have hc : 0 < x.2 := lt_of_le_of_ne h0 (Ne.symm hpos)
  set T0 : ℝ := -Real.log (x.2 / 2)
  have hT0 : Real.exp (-T0) = x.2 / 2 := by
    simp only [T0, neg_neg]; exact Real.exp_log (by positivity)
  have hsub : R ⊆ E '' Icc 0 T0 ∪ {p : Y | p.2 ≤ Real.exp (-T0)} := by
    rintro _ ⟨t, ht, rfl⟩
    by_cases htT : t ≤ T0
    · exact Or.inl ⟨t, ⟨ht, htT⟩, rfl⟩
    · right
      change Real.exp (-t) ≤ Real.exp (-T0)
      exact Real.exp_le_exp.mpr (by linarith)
  have hcl : IsClosed (E '' Icc 0 T0 ∪ {p : Y | p.2 ≤ Real.exp (-T0)}) :=
    ((isCompact_Icc.image continuous_E).isClosed).union
      (isClosed_le continuous_snd continuous_const)
  rcases closure_minimal hsub hcl hx with h | h
  · exact ⟨_, h.choose_spec.1.1, h.choose_spec.2⟩
  · exfalso
    have : x.2 ≤ x.2 / 2 := hT0 ▸ h
    linarith

abbrev X := ↥Xs

def e (t : ↥(Ici (0 : ℝ))) : X := ⟨E t.val, subset_closure ⟨t.val, t.property, rfl⟩⟩

lemma continuous_e : Continuous e :=
  (continuous_E.comp continuous_subtypeVal).subtype_mk _

lemma isEmbedding_e : IsEmbedding e := by
  have hg : Continuous (fun x : X => -x.val.2) := (continuous_snd.comp continuous_subtypeVal).neg
  have hcomp : IsEmbedding ((fun x : X => -x.val.2) ∘ e) := by
    have : ((fun x : X => -x.val.2) ∘ e) =
        (Neg.neg ∘ Real.exp) ∘ (Neg.neg ∘ (Subtype.val : ↥(Ici (0 : ℝ)) → ℝ)) := by
      funext t; rfl
    rw [this]
    exact ((Homeomorph.neg ℝ).isEmbedding.comp Real.isOpenEmbedding_exp.isEmbedding).comp
      ((Homeomorph.neg ℝ).isEmbedding.comp IsEmbedding.subtypeVal)
  exact ⟨IsInducing.of_comp continuous_e hg hcomp.isInducing,
    hcomp.injective.of_comp⟩

lemma dense_range_e : Dense (range e) := by
  rw [Subtype.dense_iff]
  have : ((↑) : X → Y) '' range e = R := by
    ext y; constructor
    · rintro ⟨_, ⟨t, rfl⟩, rfl⟩; exact ⟨t.val, t.property, rfl⟩
    · rintro ⟨t, ht, rfl⟩; exact ⟨e ⟨t, ht⟩, ⟨_, rfl⟩, rfl⟩
  rw [this]; exact subset_rfl

lemma range_e_eq : range e = {x : X | x.val.2 ≠ 0} := by
  ext x; constructor
  · rintro ⟨t, rfl⟩; exact (Real.exp_pos _).ne'
  · intro hx
    obtain ⟨t, ht, h⟩ := mem_R_of_pos x.property hx
    exact ⟨⟨t, ht⟩, Subtype.ext h⟩

lemma isOpen_range_e : IsOpen (range e) := by
  rw [range_e_eq]
  exact isOpen_ne_fun (continuous_snd.comp continuous_subtypeVal) continuous_const

lemma isRay : TopologyByExample.OpenProblems.PearlTopologyProceedings2.IsRayCompactification X := by
  refine ⟨⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩, e, isEmbedding_e, dense_range_e, isOpen_range_e⟩
  · refine ⟨e ⟨0, show (0:ℝ) ≤ 0 from le_rfl⟩, e ⟨1, show (0:ℝ) ≤ 1 from zero_le_one⟩, fun h => ?_⟩
    have := congrArg (fun x : X => x.val.2) h
    simp [e, E] at this
    have h1 : Real.exp (-1) < 1 := Real.exp_lt_one_iff.mpr (by norm_num)
    linarith
  · exact isCompact_iff_compactSpace.mp isCompact_Xs
  · exact isConnected_iff_connectedSpace.mp isConnected_R.closure
  · infer_instance
  · infer_instance

def mX (p : X × X) : X :=
  ⟨μY p.1.val p.2.val, by
    have := map_mem_closure₂ continuous_μY p.1.property p.2.property
      (u := R) (fun a ha b hb => by
        obtain ⟨t, ht, rfl⟩ := ha
        obtain ⟨u, hu, rfl⟩ := hb
        rw [μY_E]
        exact ⟨_, by simp only [mem_Ici] at *; positivity, rfl⟩)
    exact this⟩

lemma hasMean : TopologyByExample.OpenProblems.PearlTopologyProceedings2.HasMean X := by
  refine ⟨mX, ?_, ?_, ?_⟩
  · exact (continuous_μY.comp ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
  · intro x
    apply Subtype.ext
    have heq : EqOn (fun y : Y => μY y y) id R := by
      rintro _ ⟨t, -, rfl⟩
      simp only [id, μY_E]; congr 1; ring
    exact heq.closure (continuous_μY.comp (continuous_id.prodMk continuous_id))
      continuous_id x.property
  · intro x y
    apply Subtype.ext
    simp only [mX, μY, add_comm, mul_comm]

lemma coe_add_natCast (a : ℝ) (n : ℕ) : (((a + (n : ℝ)) : ℝ) : T) = (a : T) := by
  rw [AddCircle.coe_add]
  have : ((n : ℝ) : T) = 0 := by
    rw [show (n : ℝ) = n • (1 : ℝ) by simp, AddCircle.coe_nsmul, AddCircle.coe_period, smul_zero]
  rw [this, add_zero]

lemma mem_closure_base (s : ℝ) : ((l s, (0 : ℝ)) : Y) ∈ closure R := by
  have h2 : Tendsto (fun N : ℕ => (2 : ℝ) ^ N) atTop atTop :=
    tendsto_pow_atTop_atTop_of_one_lt one_lt_two
  have h3 : Tendsto (fun N : ℕ => s + (2 : ℝ) ^ N) atTop atTop :=
    tendsto_atTop_add_const_left _ _ h2
  refine mem_closure_of_tendsto (f := fun N : ℕ => E (s + 2 ^ N)) (b := atTop) ?_ ?_
  · refine Tendsto.prodMk_nhds ?_ ?_
    · refine tendsto_pi_nhds.mpr fun m => tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_ge_atTop m] with N hN
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hN
      simp only [l]
      have : (s + 2 ^ (m + k)) / 2 ^ m = s / 2 ^ m + ((2 ^ k : ℕ) : ℝ) := by
        rw [pow_add]; push_cast; field_simp
      rw [this, coe_add_natCast]
    · exact Real.tendsto_exp_comp_nhds_zero.mpr (tendsto_neg_atTop_atBot.comp h3)
  · filter_upwards [h2.eventually_ge_atTop (-s)] with N hN
    exact ⟨s + 2 ^ N, by simp only [mem_Ici]; linarith, rfl⟩

def c (s : ℝ) : X := ⟨(l s, 0), mem_closure_base s⟩

lemma continuous_c : Continuous c :=
  (continuous_l.prodMk continuous_const).subtype_mk _

lemma c_ne : c 0 ≠ c (1 / 2) := by
  intro h
  have := congrArg (fun x : X => x.val.1 0) h
  simp only [c, l, pow_zero, div_one] at this
  rw [AddCircle.coe_eq_coe_iff_of_mem_Ico (a := 0)] at this
  · norm_num at this
  · simp
  · constructor <;> norm_num

lemma not_arc : ¬ Nonempty (X ≃ₜ unitInterval) := by
  rintro ⟨φ⟩
  set ψ : X → ℝ := fun x => (φ x : ℝ)
  have hψc : Continuous ψ := continuous_subtypeVal.comp φ.continuous
  have hψi : Injective ψ := Subtype.val_injective.comp φ.injective
  have hpre : IsPreconnected (range (ψ ∘ c)) := isPreconnected_range (hψc.comp continuous_c)
  have hne : ψ (c 0) ≠ ψ (c (1 / 2)) := fun h => c_ne (hψi h)
  obtain ⟨a, b, hab, hsub⟩ : ∃ a b : ℝ, a < b ∧ Ioo a b ⊆ range (ψ ∘ c) := by
    rcases lt_or_gt_of_ne hne with h | h
    · exact ⟨_, _, h, Ioo_subset_Icc_self.trans (hpre.Icc_subset ⟨0, rfl⟩ ⟨1 / 2, rfl⟩)⟩
    · exact ⟨_, _, h, Ioo_subset_Icc_self.trans (hpre.Icc_subset ⟨1 / 2, rfl⟩ ⟨0, rfl⟩)⟩
  have hU : IsOpen (ψ ⁻¹' Ioo a b) := isOpen_Ioo.preimage hψc
  obtain ⟨s, hs⟩ := hsub (show (a + b) / 2 ∈ Ioo a b from ⟨by linarith, by linarith⟩)
  have hUne : (ψ ⁻¹' Ioo a b).Nonempty := ⟨c s, by
    change ψ (c s) ∈ Ioo a b
    rw [show ψ (c s) = (ψ ∘ c) s from rfl, hs]; exact ⟨by linarith, by linarith⟩⟩
  obtain ⟨_, ⟨t, rfl⟩, ht⟩ := dense_range_e.exists_mem_open hU hUne
  obtain ⟨s', hs'⟩ := hsub ht
  have : c s' = e t := hψi hs'
  have h2 := congrArg (fun x : X => x.val.2) this
  simp [c, e, E] at h2
  exact (Real.exp_pos _).ne' h2.symm

open TopologyByExample.OpenProblems.PearlTopologyProceedings2 in
/-- Verified resolution of TBE-OP-1651. -/
public theorem disproved : ¬ CharatonikBaconRayCompactificationWithMeanIsArc :=
  fun h => not_arc (h X isRay hasMean)

end TopologyByExample.OpenProblems.Solutions.TbeOp1651
