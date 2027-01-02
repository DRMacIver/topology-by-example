/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Omega
public import TopologyByExample.Forcing.Logic.Provable
public import TopologyByExample.Forcing.Logic.Theory

/-!
# The theories ZF and ZFC

The transitive closure conditions imply the first-order axioms of ZF.
The extra hypothesis `ChoiceIn M` coincides with satisfaction of the
well-ordering sentence. We obtain the original ZFC interface by adding it.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The separation of the theories was written by Codex (OpenAI's AI model)
working under his direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- The theory of ZF in the forcing library, including both schemas. -/
def zfTheory : ZFFormula → Prop := AxiomSystem.zf.theory

/-- The first-order theory ZFC. -/
def zfcTheory : ZFFormula → Prop := AxiomSystem.zfc.theory

theorem isSentence_zfTheory : ∀ ψ, zfTheory ψ → ψ.IsSentence :=
  fun _ ↦ AxiomSystem.zf.isSentence

theorem isSentence_zfcTheory : ∀ ψ, zfcTheory ψ → ψ.IsSentence :=
  fun _ ↦ AxiomSystem.zfc.isSentence

theorem zfcTheory_iff {φ : ZFFormula} : zfcTheory φ ↔ φ = zfcChoice ∨ zfTheory φ := by
  constructor
  · rintro (⟨a, (rfl | ha), h⟩ | h)
    · exact .inl h
    · exact .inr (.inl ⟨a, ha, h⟩)
    · exact .inr (.inr h)
  · rintro (rfl | h)
    · exact .inl ⟨.ordinalChoice, .inl rfl, rfl⟩
    · exact AxiomSystem.zf.add_extends .ordinalChoice _ h

/-- In a transitive class, the well-ordering sentence says exactly what
the additional field of a ZFC model requires. -/
theorem satisfies_zfcChoice_iff {M : Set ZFSet.{u}} (ht : IsTransitiveClass M) :
    Satisfies M zfcChoice ↔ ChoiceIn M := by
  unfold Satisfies zfcChoice
  rw [realize_all]
  constructor
  · intro h a ha
    obtain ⟨α, hα, ho, f, hf, hfunc, hy⟩ := h a ha
    refine ⟨α, hα, (realize_isOrdinal ht hα).mp ho,
      f, hf, (realize_isFunc ht hα ha hf).mp hfunc, ?_⟩
    rw [realize_ball_of_transitive ht (by simpa using ha)] at hy
    intro y hya
    have hx := hy y hya
    rw [realize_bex_of_transitive ht (by simpa using hα)] at hx
    obtain ⟨x, hxα, hp⟩ := hx
    rw [realize_bex_of_transitive ht (by simpa using hf)] at hp
    obtain ⟨p, hpf, he⟩ := hp
    have eq : p = ZFSet.pair x y := (realize_isPair ht (ht hf hpf)).mp he
    exact ⟨x, hxα, eq ▸ hpf⟩
  · intro h a ha
    obtain ⟨α, hα, ho, f, hf, hfunc, hy⟩ := h ha
    refine ⟨α, hα, (realize_isOrdinal ht hα).mpr ho,
      f, hf, (realize_isFunc ht hα ha hf).mpr hfunc, ?_⟩
    rw [realize_ball_of_transitive ht (by simpa using ha)]
    intro y hya
    rw [realize_bex_of_transitive ht (by simpa using hα)]
    obtain ⟨x, hxα, hxy⟩ := hy y hya
    refine ⟨x, hxα, ?_⟩
    rw [realize_bex_of_transitive ht (by simpa using hf)]
    exact ⟨ZFSet.pair x y, hxy, (realize_isPair ht (ht hf hxy)).mpr rfl⟩

/-- Helper: `Realize M (allN n ψ) ρ` iff `Realize M ψ ρ'` for every `n`-step `envCons` extension
`ρ'` of `ρ` with values in `M`. -/
private theorem realize_allN_of_forall {M : Set ZFSet.{u}} (n : ℕ) (ψ : ZFFormula)
    (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ M)
    (h : ∀ σ : ℕ → ZFSet.{u}, (∀ i, σ i ∈ M) → Realize M ψ σ) :
    Realize M (allN n ψ) ρ := by
  induction n generalizing ρ with
  | zero => exact h ρ hρ
  | succ n ih =>
    rw [allN, realize_all]
    intro x hxM
    exact ih (envCons x ρ) (fun | 0 => hxM | i + 1 => hρ i)

/-- Transitive models of ZF satisfy all the named axioms of ZF. -/
theorem satisfies_zfTheory {M : Set ZFSet.{u}} [TransitiveZF M] :
    ∀ ψ, zfTheory ψ → Satisfies M ψ := by
  have hTrans := TransitiveModel.trans (M := M)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  rintro ψ (⟨a, ha, hψ⟩ | h)
  · cases a <;> simp only [AxiomSystem.zf] at ha
    · change ψ = zfcExtensionality at hψ
      subst ψ
      unfold Satisfies zfcExtensionality
      simp only [realize_all, realize_imp, realize_iff, realize_mem, realize_eq,
        envCons_zero, envCons_succ]
      intro x hxM y hyM hiff
      ext z
      exact ⟨fun hzx => (hiff z (hTrans hxM hzx)).mp hzx,
        fun hzy => (hiff z (hTrans hyM hzy)).mpr hzy⟩
    · change ψ = zfcFoundation at hψ
      subst ψ
      unfold Satisfies zfcFoundation
      rw [realize_all]
      intro x hxM
      rw [realize_imp, realize_ex, realize_bex_of_transitive hTrans hxM]
      rintro ⟨y₀, _, hy₀x⟩
      let S : Set Ordinal.{u} := { α | ∃ y ∈ x, α = y.rank }
      have hSne : S.Nonempty := ⟨y₀.rank, y₀, hy₀x, rfl⟩
      obtain ⟨y, hyx, hyr⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      refine ⟨y, hyx, ?_⟩
      rw [realize_not, realize_bex_of_transitive hTrans (by simpa using hxM)]
      rintro ⟨z, hzx, hzy⟩
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨z, hzx, rfl⟩ (hyr ▸ ZFSet.rank_lt_of_mem hzy)
    · change ψ = zfcPairing at hψ
      subst ψ
      unfold Satisfies zfcPairing
      simp only [realize_all, realize_ex]
      intro x hxM y hyM
      refine ⟨{x, y}, TransitiveModel.upair_mem hxM hyM, ?_⟩
      exact (realize_isUPair hTrans (TransitiveModel.upair_mem hxM hyM)).mpr rfl
    · change ψ = zfcUnion at hψ
      subst ψ
      unfold Satisfies zfcUnion
      rw [realize_all]
      intro x hxM
      rw [realize_ex]
      refine ⟨ZFSet.sUnion x, TransitiveModel.sUnion_mem hxM, ?_⟩
      rw [realize_and, realize_ball_of_transitive hTrans (by simpa using hxM),
        realize_ball_of_transitive hTrans (TransitiveModel.sUnion_mem hxM)]
      refine ⟨fun w hwx => ?_, fun z hz => ?_⟩
      · rw [realize_ball_of_transitive hTrans (hTrans hxM hwx)]
        intro z hzw
        exact ZFSet.mem_sUnion.mpr ⟨w, hwx, hzw⟩
      · rw [realize_bex_of_transitive hTrans (by simpa using hxM)]
        exact ZFSet.mem_sUnion.mp hz
    · change ψ = zfcPowerset at hψ
      subst ψ
      unfold Satisfies zfcPowerset
      rw [realize_all]
      intro x hxM
      rw [realize_ex]
      obtain ⟨p, hpM, hp⟩ := TransitiveModel.powerset hxM
      refine ⟨p, hpM, ?_⟩
      rw [realize_all]
      intro y hyM
      rw [realize_iff, realize_mem, realize_subset hTrans hyM]
      simp only [envCons_zero, envCons_succ, hp]
      exact ⟨And.right, fun hsub => ⟨hyM, hsub⟩⟩
    · change ψ = zfcInfinity at hψ
      subst ψ
      unfold Satisfies zfcInfinity
      rw [realize_ex]
      exact ⟨ZFSet.omega, TransitiveModel.omega_mem,
        (realize_isOmega_iff hTrans TransitiveModel.omega_mem).mpr rfl⟩
    · obtain ⟨φ, n, _, rfl⟩ := hψ
      unfold Satisfies zfcSeparation
      refine realize_allN_of_forall n _ _ (fun _ => h0M) fun σ hσ => ?_
      rw [realize_all]
      intro a haM
      rw [realize_ex]
      obtain ⟨b, hbM, hb⟩ := TransitiveModel.separation φ σ hσ a haM
      refine ⟨b, hbM, ?_⟩
      rw [realize_all]
      intro x hxM
      rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex]
      simp only [envCons_zero, envCons_succ, hb]
      refine and_congr_right fun _ => realize_congr fun i _ => ?_
      cases i <;> rfl
    · obtain ⟨φ, n, _, rfl⟩ := hψ
      unfold Satisfies zfcCollection
      refine realize_allN_of_forall n _ _ (fun _ => h0M) fun σ hσ => ?_
      rw [realize_all]
      intro a haM
      rw [realize_imp, realize_ball_of_transitive hTrans haM, realize_ex]
      intro hprem
      have hex : ∀ x ∈ a, ∃ y ∈ M, Realize M φ (envCons x (envCons y σ)) := by
        intro x hx
        obtain ⟨y, hyM, hxy⟩ := hprem x hx
        rw [realize_reindex] at hxy
        exact ⟨y, hyM, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hxy⟩
      obtain ⟨b, hbM, hb⟩ := TransitiveModel.collection φ σ hσ a haM hex
      refine ⟨b, hbM, ?_⟩
      rw [realize_ball_of_transitive hTrans (by simpa using haM)]
      intro x hx
      rw [realize_bex_of_transitive hTrans (by simpa using hbM)]
      obtain ⟨y, hyb, hxy⟩ := hb x hx
      refine ⟨y, hyb, ?_⟩
      rw [realize_reindex]
      exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hxy
  · exact False.elim h

/-- Every transitive model of ZFC satisfies the corresponding first-order theory. -/
theorem satisfies_zfcTheory {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∀ ψ, zfcTheory ψ → Satisfies M ψ := by
  intro ψ hψ
  rcases zfcTheory_iff.mp hψ with rfl | h
  · exact (satisfies_zfcChoice_iff TransitiveModel.trans).mpr TransitiveModel.choice
  · exact satisfies_zfTheory _ h

/-- The arbitrary-structure API agrees with the transitive model of ZF. -/
theorem TransitiveZF.models (M : Set ZFSet.{u}) [TransitiveZF M] :
    (MembershipModel.ofClass M TransitiveZF.nonempty).Models AxiomSystem.zf.theory :=
  fun ψ hψ ↦ (MembershipModel.holds_ofClass _ (isSentence_zfTheory ψ hψ)).mpr
    (satisfies_zfTheory ψ hψ)

/-- A transitive model of ZF models ZFC precisely when it satisfies Choice. -/
theorem TransitiveZF.models_zfc_iff (M : Set ZFSet.{u}) [TransitiveZF M] :
    (MembershipModel.ofClass M TransitiveZF.nonempty).Models AxiomSystem.zfc.theory ↔
      ChoiceIn M := by
  rw [MembershipModel.models_zfc, and_iff_right (TransitiveZF.models M),
    MembershipModel.holds_ofClass (φ := zfcChoice) _ rfl,
    satisfies_zfcChoice_iff TransitiveZF.trans]

/-- A transitive model with explicit failure of Choice. -/
theorem TransitiveZF.models_zfNotChoice_iff (M : Set ZFSet.{u}) [TransitiveZF M] :
    (MembershipModel.ofClass M TransitiveZF.nonempty).Models AxiomSystem.zfNotChoice.theory ↔
      ¬ ChoiceIn M := by
  rw [MembershipModel.models_zfNotChoice, and_iff_right (TransitiveZF.models M),
    MembershipModel.holds_ofClass (φ := zfcChoice) _ rfl,
    satisfies_zfcChoice_iff TransitiveZF.trans]

/-! ### Unprovability from countable transitive models -/

/-- If a closed sentence `φ` fails in some countable transitive model of ZFC, then `ZFC` does not
prove `φ`. -/
theorem not_provable_zfc_of_ctm {φ : ZFFormula}
    (h : ∃ M : CTM.{0}, ¬ Satisfies M.carrier φ) :
    ¬ Provable zfcTheory φ := by
  intro hprov
  obtain ⟨M, hnot⟩ := h
  exact hnot (hprov.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory)

/-- If a closed sentence `φ` holds in some countable transitive model of ZFC, then `ZFC` does not
prove `¬ φ` (i.e., `φ` is consistent with `ZFC`). -/
theorem not_provable_zfc_not_of_ctm {φ : ZFFormula}
    (h : ∃ M : CTM.{0}, Satisfies M.carrier φ) :
    ¬ Provable zfcTheory (.not φ) := by
  intro hprov
  obtain ⟨M, hsat⟩ := h
  exact (hprov.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory) hsat

end TopologyByExample.Forcing
