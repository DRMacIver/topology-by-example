/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0562.Faithfulness

/-!
# The two cube bounds in a transitive model

The small cube map for the internal resolution uses an uncountable subfamily
of the ordinary binary coordinates on the internal power set of `ω₁`.
We verify the pattern condition for these coordinates. When `2^ℵ₁ = 𝔠`, the
larger cube is ruled out by a diagonal argument in the same model.

This reduces the negative model problem to constructing a compact Hausdorff
topology with the required coordinates and no converging sequence on the
internal power set of `ω₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing TransitiveModel PerfectNormal

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T D P I κ : ZFSet.{0}}

/-- A family realizing every pattern cannot be as large as the carrier.
Separate the diagonal pattern inside the model. -/
theorem FamilyIn.no_injection (hx : X ∈ M) (hd : D ∈ M) (h : FamilyIn M X T D) :
    ¬ HasInjectionIn M X D := by
  rintro ⟨f, hf, hi⟩
  let diag := fun U : ZFSet.{0} ↦ ∃ y ∈ X, ZFSet.pair y U ∈ f ∧ y ∉ U
  let A := ZFSet.sep diag D
  have hdef : Definable1 M diag :=
    (Delta0Pred.bex_const trans hx ((Delta0Pred.pair_mem_const trans nonempty hf 0 1).and
      (Delta0Pred.mem nonempty 0 1).not)).toDefinable
  have ha : A ∈ M := sep_mem_of_definable hdef hd
  obtain ⟨O, _, _, hp⟩ := h.2
  obtain ⟨x, hx', _, he⟩ := hp A ha ZFSet.sep_subset
  obtain ⟨U, hu, -⟩ := hi.1.2 x hx'
  have hd' : U ∈ D := (ZFSet.pair_mem_prod.mp (hi.1.1 hu)).2
  have hn : x ∉ U := by
    intro hmem
    obtain ⟨_, y, hy, hpair, hnot⟩ := ZFSet.mem_sep.mp ((he U hd').mp hmem)
    exact hnot (hi.2 x hx' y hy U hd' hu hpair ▸ hmem)
  exact hn ((he U hd').mpr (ZFSet.mem_sep.mpr ⟨hd', x, hx', hu, hn⟩))

/-- On any internally small enough space the large cube image is impossible. -/
theorem not_cubeIn_of_injection (hx : X ∈ M) (hp : P ∈ M) (h : HasInjectionIn M X P) :
    ¬ CubeIn M X T P true := by
  rintro ⟨D, hd, hD, hinj⟩
  exact hD.no_injection hx hd (hasInjectionIn_trans hx hp hd h hinj)

/-- The positive side of binary coordinate `i` on a set of subsets. -/
def coordinate (X i : ZFSet.{0}) := ZFSet.sep (fun y ↦ i ∈ y) X

private theorem coordinate_definable (hx : X ∈ M) :
    Definable2 M (fun i U ↦ U = coordinate X i) := by
  have hd : Delta0Pred M (fun ρ ↦
      (∀ y ∈ ρ 1, y ∈ X ∧ ρ 0 ∈ y) ∧ (∀ y ∈ X, ρ 0 ∈ y → y ∈ ρ 1)) :=
    (Delta0Pred.ball trans 1 ((Delta0Pred.mem_const hx 0).and
      (Delta0Pred.mem nonempty 1 0))).and (Delta0Pred.ball_const trans hx
        ((Delta0Pred.mem nonempty 1 0).imp (Delta0Pred.mem nonempty 0 2)))
  refine hd.toDefinable.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨h, h'⟩
    exact ZFSet.ext fun y ↦ ⟨fun hy ↦ ZFSet.mem_sep.mpr (h y hy),
      fun hy ↦ h' y (ZFSet.mem_sep.mp hy).1 (ZFSet.mem_sep.mp hy).2⟩
  · intro he
    rw [he]
    exact ⟨fun _ hy ↦ ZFSet.mem_sep.mp hy, fun _ hy hi ↦ ZFSet.mem_sep.mpr ⟨hy, hi⟩⟩

/-- Clopen coordinates indexed by `I`. -/
def ClopenCoordinates (X T I : ZFSet.{0}) : Prop :=
  ∀ i ∈ I, coordinate X i ∈ T ∧ X \ coordinate X i ∈ T

/-- Any uncountable collection of ordinary clopen coordinates on an internal
power set gives the smaller cube image. -/
theorem cubeIn_of_clopen_coordinates (hk : κ ∈ M) (ht : T ∈ M) (hi : I ∈ M)
    (hsub : I ⊆ κ) (hunc : ¬ IsCountableIn M I)
    (htop : IsTopologyIn M (powersetIn M κ) T)
    (hc : ClopenCoordinates (powersetIn M κ) T I) :
    CubeIn M (powersetIn M κ) T P false := by
  let X := powersetIn M κ
  have hx : X ∈ M := powersetIn_mem hk
  obtain ⟨f, hf, hfun, hdom, he⟩ := mkFuncIn_mem hi
    (fun i h ↦ trans ht (hc i h).1) (coordinate_definable hx)
  have hF : ZFSet.IsFunc I (ran f) f := hdom ▸ hfun.isFunc_dom_ran
  have hrange : ∀ U ∈ ran f, ∃ i ∈ I, U = coordinate X i := by
    intro U hu
    obtain ⟨i, hpair⟩ := mem_ran.mp hu
    have hi' : i ∈ I := hdom ▸ mem_dom.mpr ⟨U, hpair⟩
    exact ⟨i, hi', (apply_eq_of_mem hfun hpair).symm.trans (he i hi')⟩
  have hInj : HasInjectionIn M I (ran f) := by
    refine ⟨f, hf, isInjection_of_apply_inj hF fun i hi' j hj hij ↦ ?_⟩
    rw [he i hi', he j hj] at hij
    have hc' : ({i} : ZFSet.{0}) ∈ X :=
      (mem_powersetIn hk).mpr ⟨singleton_mem (trans hi hi'),
        fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hsub hi'⟩
    have hmem : ({i} : ZFSet.{0}) ∈ coordinate X j :=
      hij ▸ ZFSet.mem_sep.mpr ⟨hc', ZFSet.mem_singleton.mpr rfl⟩
    exact (ZFSet.mem_singleton.mp (ZFSet.mem_sep.mp hmem).2).symm
  refine ⟨ran f, ran_mem hf, ?_, fun h ↦
    hunc (isCountableIn_of_hasInjectionIn hi (ran_mem hf) hInj h)⟩
  obtain ⟨O, ho, hO⟩ := htop.2.2.2 ∅ (empty_mem M) (ZFSet.empty_subset T)
  refine ⟨?_, O, ho, ?_, ?_⟩
  · intro U hu
    obtain ⟨i, hi', rfl⟩ := hrange U hu
    exact (hc i hi').1
  · intro U hu
    obtain ⟨i, hi', rfl⟩ := hrange U hu
    exact ⟨_, (hc i hi').2, fun x hx' _ ↦ ZFSet.mem_sdiff.trans (and_iff_right hx')⟩
  · intro A ha _
    let B := ZFSet.sep (fun i ↦ ∃ U ∈ A, ZFSet.pair i U ∈ f) I
    have hb : B ∈ M := by
      apply sep_mem_of_definable _ hi
      exact (Delta0Pred.bex_const trans ha
        (Delta0Pred.pair_mem_const trans nonempty hf 1 0)).toDefinable
    have hbX : B ∈ X := (mem_powersetIn hk).mpr ⟨hb, ZFSet.sep_subset.trans hsub⟩
    refine ⟨B, hbX, fun h ↦ ?_, fun U hu ↦ ?_⟩
    · obtain ⟨V, hv, -⟩ := (hO B hbX).mp h
      exact ZFSet.notMem_empty V hv
    · obtain ⟨i, hi', rfl⟩ := hrange U hu
      have hei : apply f i = coordinate X i := he i hi'
      conv_lhs => unfold coordinate
      rw [ZFSet.mem_sep, and_iff_right hbX, ZFSet.mem_sep, and_iff_right hi']
      constructor
      · rintro ⟨V, hv, hpair⟩
        rwa [← hei, apply_eq_of_mem hfun hpair]
      · intro hmem
        exact ⟨_, hmem, hei ▸ pair_apply_mem hfun (hdom ▸ hi')⟩

/-- The topological input needed inside the negative model. The carrier consists
of the internal subsets of `ω₁` and an uncountable set of the ordinary coordinates
is continuous in the proposed topology. -/
def HasResolutionIn (M : Set ZFSet.{0}) [TransitiveModel M] : Prop :=
  let X := powersetIn M (aleph1In M)
  ∃ T ∈ M, IsTopologyIn M X T ∧ CompactIn M X T false ∧ HausdorffIn X T ∧
    ¬ ConvergesIn M X T ∧ ∃ I ∈ M, I ⊆ aleph1In M ∧ ¬ IsCountableIn M I ∧
      ClopenCoordinates X T I

/-- At `2^ℵ₁ = 𝔠`, a resolution in the model refutes the first-order sentence. -/
theorem not_satisfies_sentence_of_resolution (hpow : PowerAleph1EqContinuumIn M)
    (h : HasResolutionIn M) : ¬ Satisfies M sentence := by
  obtain ⟨T, ht, htop, hk, hT, hn, I, hi, hsub, hunc, hc⟩ := h
  have hx := powersetIn_mem (M := M) aleph1In_mem
  intro hs
  exact not_cubeIn_of_injection hx (powersetIn_mem omega_mem) hpow
    (satisfies_sentence.mp hs _ hx T ht htop hk hT hn
      (cubeIn_of_clopen_coordinates aleph1In_mem ht hi hsub hunc htop hc))

end TopologyByExample.OpenProblems.Solutions.TbeOp0562
