import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_11.I3_11_3
import Engelking.Ch3.S3_11.I3_11_4
import Engelking.Ch3.S3_11.I3_11_7
import Engelking.Ch3.S3_11.I3_11_8
import Engelking.Ch3.S3_11.I3_11_9

open Set Topology

namespace Engelking

universe u

/-- Private helper: realcompactness is invariant under homeomorphisms. -/
private theorem i31110_realcompact_of_homeomorph {Z W : Type u} [TopologicalSpace Z]
    [TopologicalSpace W] (e : Z ≃ₜ W) (hZ : IsRealcompactSpace Z) : IsRealcompactSpace W := by
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hZ
  refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨m, f ∘ e.symm, hf.comp e.symm.isEmbedding, ?_⟩
  rw [e.symm.surjective.range_comp f]
  exact hfc

/-- Private helper: a space with a closed embedding into `ℝ` is realcompact. -/
private theorem i31110_realcompact_of_closedEmbedding_real {Z : Type u} [TopologicalSpace Z]
    {e : Z → ℝ} (he : IsClosedEmbedding e) : IsRealcompactSpace Z := by
  let Q : (ULift.{u} Unit → ℝ) ≃ₜ RealPower (Cardinal.mk (ULift.{u} Unit)) :=
    Homeomorph.piCongrLeft (Y := fun _ : (Cardinal.mk (ULift.{u} Unit)).out => ℝ)
      (Cardinal.outMkEquiv (α := ULift.{u} Unit)).symm
  let D : ℝ ≃ₜ (ULift.{u} Unit → ℝ) := (Homeomorph.funUnique (ULift.{u} Unit) ℝ).symm
  have hDe : IsClosedEmbedding (D ∘ e) := D.isClosedEmbedding.comp he
  refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨Cardinal.mk (ULift.{u} Unit), Q ∘ (D ∘ e), ?_, ?_⟩
  · exact Q.isEmbedding.comp hDe.isEmbedding
  · rw [Set.range_comp]
    exact Q.isClosed_image.2 hDe.isClosed_range

/-- Private helper: a compact space satisfying the Tychonoff axioms is realcompact. -/
private theorem i31110_realcompact_of_compact {Z : Type u} [TopologicalSpace Z] [CompactSpace Z]
    (hZ : IsTychonoff Z) : IsRealcompactSpace Z := by
  refine ⟨hZ, ?_⟩
  rintro ⟨Y, τ, r, hY, hRC1, -⟩
  let : TopologicalSpace Y := τ
  have hT := isTychonoff_iff.mp hY
  have : T1Space Y := hT.1
  have : CompletelyRegularSpace Y := hT.2
  have : T2Space Y := inferInstance
  obtain ⟨hemb, hne, -⟩ := hRC1
  have hcl : IsClosed (range r) := (isCompact_range hemb.continuous).isClosed
  exact hne hcl.closure_eq.symm

/-- Private helper: the real interval `(0,1]`, as a subset of `ULift ℝ` (the universe of `βX`). -/
private def i31110_B : Set (ULift.{u} ℝ) := {y | 0 < y.down ∧ y.down ≤ 1}

/-- Private helper: the closed half-line `[1, ∞)`, as a subset of `ULift ℝ`. -/
private def i31110_C : Set (ULift.{u} ℝ) := {y | 1 ≤ y.down}

private theorem i31110_down_continuous : Continuous (fun y : ULift.{u} ℝ => y.down) :=
  Homeomorph.ulift.continuous

/-- Private helper: `(0,1]` is homeomorphic to `[1,∞)` by `t ↦ 1/t`. -/
private noncomputable def i31110_BC : ↥i31110_B.{u} ≃ₜ ↥i31110_C.{u} where
  toFun y := ⟨ULift.up (1 / y.1.down), by
    have h : 0 < y.1.down ∧ y.1.down ≤ 1 := y.2
    show 1 ≤ 1 / y.1.down
    exact (one_le_div h.1).2 h.2⟩
  invFun z := ⟨ULift.up (1 / z.1.down), by
    have h : 1 ≤ z.1.down := z.2
    have hpos : 0 < z.1.down := by linarith
    show 0 < 1 / z.1.down ∧ 1 / z.1.down ≤ 1
    exact ⟨one_div_pos.2 hpos, (div_le_one hpos).2 h⟩⟩
  left_inv y := Subtype.ext (by
    show ULift.up (1 / (1 / y.1.down)) = y.1
    rw [one_div_one_div])
  right_inv z := Subtype.ext (by
    show ULift.up (1 / (1 / z.1.down)) = z.1
    rw [one_div_one_div])
  continuous_toFun := by
    refine Continuous.subtype_mk (Homeomorph.ulift.symm.continuous.comp
      (continuous_const.div (i31110_down_continuous.comp continuous_subtype_val) ?_)) _
    intro y
    have h : 0 < y.1.down ∧ y.1.down ≤ 1 := y.2
    exact h.1.ne'
  continuous_invFun := by
    refine Continuous.subtype_mk (Homeomorph.ulift.symm.continuous.comp
      (continuous_const.div (i31110_down_continuous.comp continuous_subtype_val) ?_)) _
    intro z
    have h : 1 ≤ z.1.down := z.2
    exact (lt_of_lt_of_le one_pos h).ne'

/-- Private helper: `(0,1]` (in `ULift ℝ`) is realcompact. -/
private theorem i31110_B_realcompact : IsRealcompactSpace ↥i31110_B.{u} := by
  have hR : IsRealcompactSpace (ULift.{u} ℝ) :=
    i31110_realcompact_of_closedEmbedding_real (e := fun y : ULift.{u} ℝ => y.down)
      Homeomorph.ulift.isClosedEmbedding
  have hCc : IsClosed i31110_C.{u} := isClosed_le continuous_const i31110_down_continuous
  have hC : IsRealcompactSpace ↥i31110_C.{u} := isRealcompactSpace_of_isClosed hR hCc
  exact i31110_realcompact_of_homeomorph i31110_BC.symm hC

/-- Engelking 3.11.10. For a Tychonoff space `X`, realcompactness is equivalent to the following condition on
the Čech–Stone compactification `βX`: every point of `βX` outside `X` is the zero of a continuous map
`βX → I` that is strictly positive at every point of `X`. -/
theorem isRealcompactSpace_iff_forall_beta_remainder_exists_zero (X : Type u) [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsRealcompactSpace X ↔
      ∀ x₀ : (betaCompactification X hX).Y, x₀ ∉ range (betaCompactification X hX).c →
        ∃ h : (betaCompactification X hX).Y → unitInterval, Continuous h ∧ h x₀ = 0 ∧
          ∀ x : X, 0 < h ((betaCompactification X hX).c x) := by
  set K := betaCompactification X hX with hKdef
  constructor
  · -- forward direction
    intro hR x₀ hx₀
    rcases hR with ⟨-, hno⟩
    set S : Set K.Y := range K.c ∪ {x₀} with hS
    have hdense : closure (range K.c) = univ := K.dense.closure_range
    have hKT : IsTychonoff K.Y := isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩
    have hSC : IsTychonoff ↥S := isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩
    let r : X → ↥S := fun x => ⟨K.c x, Or.inl ⟨x, rfl⟩⟩
    have himage : Subtype.val '' range r = range K.c := by
      ext y
      constructor
      · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
        exact ⟨x, rfl⟩
      · rintro ⟨x, rfl⟩
        exact ⟨r x, ⟨x, rfl⟩, rfl⟩
    have hRC1 : IsRC1 r := by
      refine ⟨?_, ?_, ?_⟩
      · have h : IsEmbedding (Subtype.val ∘ r) := K.isEmbedding
        exact (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp h
      · intro h
        have hmem : (⟨x₀, Or.inr (Set.mem_singleton x₀)⟩ : ↥S) ∈ closure (range r) := by
          rw [closure_subtype]
          show x₀ ∈ closure (Subtype.val '' range r)
          rw [himage, hdense]
          exact mem_univ _
        rw [← h] at hmem
        obtain ⟨x, hx⟩ := hmem
        exact hx₀ ⟨x, congrArg Subtype.val hx⟩
      · refine eq_univ_of_forall fun p => ?_
        rw [closure_subtype]
        show p.1 ∈ closure (Subtype.val '' range r)
        rw [himage, hdense]
        exact mem_univ _
    have hnoext : ∃ K' : X → ℝ, Continuous K' ∧ (∀ x, 1 ≤ K' x) ∧
        ¬ ∃ G : ↥S → ℝ, Continuous G ∧ G ∘ r = K' := by
      by_contra hcon
      have hcon' : ∀ K'' : X → ℝ, Continuous K'' → (∀ x, 1 ≤ K'' x) →
          ∃ G : ↥S → ℝ, Continuous G ∧ G ∘ r = K'' := fun K'' hK'' hK''1 => by
        by_contra hG
        exact hcon ⟨K'', hK'', hK''1, hG⟩
      apply hno
      refine ⟨↥S, inferInstance, r, hSC, hRC1, ?_⟩
      intro F hF
      have hg1 : Continuous (fun x => 1 + max (F x) 0) :=
        continuous_const.add (hF.max continuous_const)
      have hg2 : Continuous (fun x => 1 - min (F x) 0) :=
        continuous_const.sub (hF.min continuous_const)
      have hge1 : ∀ x, 1 ≤ 1 + max (F x) 0 := fun x => by
        have := le_max_right (F x) 0
        linarith
      have hge2 : ∀ x, 1 ≤ 1 - min (F x) 0 := fun x => by
        have := min_le_right (F x) 0
        linarith
      obtain ⟨G1, hG1, hG1e⟩ := hcon' _ hg1 hge1
      obtain ⟨G2, hG2, hG2e⟩ := hcon' _ hg2 hge2
      refine ⟨fun p => G1 p - G2 p, hG1.sub hG2, ?_⟩
      funext x
      have e1 := congrFun hG1e x
      have e2 := congrFun hG2e x
      simp only [Function.comp_apply] at e1 e2 ⊢
      rw [e1, e2]
      have := min_add_max (F x) 0
      linarith
    obtain ⟨K', hK'c, hK'1, hK'no⟩ := hnoext
    have hK'pos : ∀ x, 0 < K' x := fun x => lt_of_lt_of_le one_pos (hK'1 x)
    let k : X → unitInterval := fun x =>
      ⟨(K' x)⁻¹, ⟨(inv_pos.2 (hK'pos x)).le, inv_le_one_of_one_le₀ (hK'1 x)⟩⟩
    have hk : Continuous k :=
      Continuous.subtype_mk (hK'c.inv₀ (fun x => (hK'pos x).ne')) _
    have hHc : Continuous (stoneCechExtend hk) := continuous_stoneCechExtend hk
    have hHk : ∀ x, stoneCechExtend hk (K.c x) = k x := fun x => stoneCechExtend_stoneCechUnit hk x
    refine ⟨stoneCechExtend hk, hHc, ?_, fun x => ?_⟩
    · by_contra hne
      apply hK'no
      have hne' : ∀ p : ↥S, ((stoneCechExtend hk p.1 : unitInterval) : ℝ) ≠ 0 := by
        rintro ⟨p, hp⟩
        rcases hp with ⟨x, rfl⟩ | hp
        · show ((stoneCechExtend hk (K.c x) : unitInterval) : ℝ) ≠ 0
          rw [hHk x]
          show (K' x)⁻¹ ≠ 0
          exact inv_ne_zero (hK'pos x).ne'
        · rw [Set.mem_singleton_iff] at hp
          subst hp
          intro h0
          exact hne (Subtype.ext h0)
      refine ⟨fun p => 1 / ((stoneCechExtend hk p.1 : unitInterval) : ℝ), ?_, ?_⟩
      · exact continuous_const.div
          (continuous_subtype_val.comp (hHc.comp continuous_subtype_val)) hne'
      · funext x
        simp only [Function.comp_apply]
        show 1 / ((stoneCechExtend hk (K.c x) : unitInterval) : ℝ) = K' x
        rw [hHk x]
        show 1 / (K' x)⁻¹ = K' x
        rw [one_div, inv_inv]
    · show (0 : unitInterval) < stoneCechExtend hk (K.c x)
      rw [hHk x]
      have hval : (0 : ℝ) < ((K' x)⁻¹) := inv_pos.2 (hK'pos x)
      exact Subtype.coe_lt_coe.mp hval
  · -- backward direction
    intro hP
    have hKT : IsTychonoff K.Y := isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩
    have hKR : IsRealcompactSpace K.Y := i31110_realcompact_of_compact hKT
    have hPz : ∀ z : {z : K.Y // z ∉ range K.c}, ∃ h : K.Y → unitInterval,
        Continuous h ∧ h z.1 = 0 ∧ ∀ x : X, 0 < h (K.c x) :=
      fun z => hP z.1 z.2
    choose H hHc hHz hHpos using hPz
    have hpre : ∀ z : {z : K.Y // z ∉ range K.c},
        IsRealcompactSpace ↥((fun p : K.Y => (ULift.up (H z p : ℝ) : ULift.{u} ℝ)) ⁻¹' i31110_B.{u}) := by
      intro z
      have hf : Continuous (fun p : K.Y => (ULift.up (H z p : ℝ) : ULift.{u} ℝ)) :=
        Homeomorph.ulift.symm.continuous.comp (continuous_subtype_val.comp (hHc z))
      exact isRealcompactSpace_preimage_of_continuous hKR hf i31110_B_realcompact
    let A : Option {z : K.Y // z ∉ range K.c} → Set K.Y := fun o =>
      Option.elim o univ (fun z => (fun p : K.Y => (ULift.up (H z p : ℝ) : ULift.{u} ℝ)) ⁻¹' i31110_B.{u})
    have hA : ∀ o, IsRealcompactSpace ↥(A o) := by
      intro o
      cases o with
      | none => exact i31110_realcompact_of_homeomorph (Homeomorph.Set.univ K.Y).symm hKR
      | some z => exact hpre z
    have hset : (⋂ o, A o) = range K.c := by
      ext p
      rw [Set.mem_iInter]
      constructor
      · intro hp
        by_contra hpc
        have hp' : p ∈ A (some ⟨p, hpc⟩) := hp (some ⟨p, hpc⟩)
        have hmem : (0 : ℝ) < (H ⟨p, hpc⟩ p : ℝ) := hp'.1
        have h0 : H ⟨p, hpc⟩ p = 0 := hHz ⟨p, hpc⟩
        have h2 : ((H ⟨p, hpc⟩ p : unitInterval) : ℝ) = 0 := by rw [h0]; rfl
        linarith
      · rintro ⟨x, rfl⟩ o
        cases o with
        | none => exact mem_univ _
        | some z =>
          show ((ULift.up (H z (K.c x) : ℝ) : ULift.{u} ℝ)) ∈ i31110_B.{u}
          refine ⟨?_, ?_⟩
          · exact Subtype.coe_lt_coe.mpr (hHpos z x)
          · exact (H z (K.c x)).2.2
    have hI : IsRealcompactSpace ↥(range K.c) := by
      rw [← hset]
      exact isRealcompactSpace_iInter_of_isRealcompactSpace A hA
    exact i31110_realcompact_of_homeomorph K.isEmbedding.toHomeomorph.symm hI

end Engelking
